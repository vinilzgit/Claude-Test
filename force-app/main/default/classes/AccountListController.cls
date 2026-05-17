public with sharing class AccountListController {

    @AuraEnabled(cacheable=true)
    public static AccountResult getAccounts(Integer limitSize) {
        if (limitSize == null || limitSize < 1) {
            limitSize = 5;
        }

        List<Account> accounts = [
            SELECT Id, Name, Industry, Phone, AnnualRevenue, Rating
            FROM Account
            WHERE Name != null
            ORDER BY Name ASC
            LIMIT :limitSize
        ];

        Integer totalCount = [SELECT COUNT() FROM Account WHERE Name != null];

        AccountResult result = new AccountResult();
        result.accounts = accounts;
        result.totalCount = totalCount;
        return result;
    }

    public class AccountResult {
        @AuraEnabled public List<Account> accounts;
        @AuraEnabled public Integer totalCount;
    }
}