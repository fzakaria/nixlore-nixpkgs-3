From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud update: General error: 1 no such table: oc_appconfig
Date: Fri, 23 Aug 2019 05:50:34 +0000
Message-ID: <67323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67323
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have been trying to upgrade my nextcloud server via nixops but activation fails because of a nextcloud error:

systemctl status nextcloud-setup.service                                                                                                                                                                                                                         
```
● nextcloud-setup.service
   Loaded: loaded (/nix/store/ny7pszv7x741kmqamsxhhiz2haxizlmc-unit-nextcloud-setup.service/nextcloud-setup.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Fri 2019-08-23 14:38:08 JST; 25s ago
  Process: 2208 ExecStart=/nix/store/vadyi9z59gybajxdgv9xb2mxcslawpws-unit-script-nextcloud-setup-start (code=exited, status=1/FAILURE)
 Main PID: 2208 (code=exited, status=1/FAILURE)

Aug 23 14:38:08 gitolite vadyi9z59gybajxdgv9xb2mxcslawpws-unit-script-nextcloud-setup-start[2208]: #25 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(114): OC_App::getEnabledApps()
Aug 23 14:38:08 gitolite vadyi9z59gybajxdgv9xb2mxcslawpws-unit-script-nextcloud-setup-start[2208]: #26 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/base.php(640): OC_App::loadApps(Array)
Aug 23 14:38:08 gitolite vadyi9z59gybajxdgv9xb2mxcslawpws-unit-script-nextcloud-setup-start[2208]: #27 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/base.php(1056): OC::init()
Aug 23 14:38:08 gitolite vadyi9z59gybajxdgv9xb2mxcslawpws-unit-script-nextcloud-setup-start[2208]: #28 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/console.php(46): require_once('/nix/store/i2xy...')
Aug 23 14:38:08 gitolite vadyi9z59gybajxdgv9xb2mxcslawpws-unit-script-nextcloud-setup-start[2208]: #29 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/occ(11): require_once('/nix/store/i2xy...')
Aug 23 14:38:08 gitolite sudo[2214]: pam_unix(sudo:session): session closed for user nextcloud
Aug 23 14:38:08 gitolite vadyi9z59gybajxdgv9xb2mxcslawpws-unit-script-nextcloud-setup-start[2208]: #30 {main}
Aug 23 14:38:08 gitolite systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Aug 23 14:38:08 gitolite systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Aug 23 14:38:08 gitolite systemd[1]: Failed to start nextcloud-setup.service.

```

I tried to run manually the script launched by the systemd service and here is the error
```
/nix/store/vadyi9z59gybajxdgv9xb2mxcslawpws-unit-script-nextcloud-setup-start                                                                                                                                                                                    
An unhandled exception has been thrown:
PDOException: SQLSTATE[HY000]: General error: 1 no such table: oc_appconfig in /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Driver/PDOConnection.php:107
Stack trace:
#0 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Driver/PDOConnection.php(107): PDO->query('SELECT * FROM "...')
#1 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Connection.php(935): Doctrine\DBAL\Driver\PDOConnection->query('SELECT * FROM "...')
#2 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/DB/Connection.php(195): Doctrine\DBAL\Connection->executeQuery('SELECT * FROM "...', Array, Array, NULL)
#3 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Query/QueryBuilder.php(219): OC\DB\Connection->executeQuery('SELECT * FROM "...', Array, Array)
#4 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/DB/QueryBuilder/QueryBuilder.php(214): Doctrine\DBAL\Query\QueryBuilder->execute()
#5 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppConfig.php(316): OC\DB\QueryBuilder\QueryBuilder->execute()
#6 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppConfig.php(94): OC\AppConfig->loadConfigValues()
#7 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppConfig.php(272): OC\AppConfig->getApps()
#8 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(882): OC\AppConfig->getValues(false, 'installed_versi...')
#9 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(501): OC_App::getAppVersions()
#10 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\Server->OC\{closure}(Object(OC\Server))
#11 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('OC\\Memcache\\Fac...')
#12 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppFramework/Utility/SimpleContainer.php(165): OC\ServerContainer->query('OC\\Memcache\\Fac...')
#13 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
#14 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('MemCacheFactory')
#15 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(1541): OC\ServerContainer->query('MemCacheFactory')
#16 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(697): OC\Server->getMemCacheFactory()
#17 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\Server->OC\{closure}(Object(OC\Server))
#18 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('OC\\App\\AppManag...')
#19 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppFramework/Utility/SimpleContainer.php(165): OC\ServerContainer->query('OC\\App\\AppManag...')
#20 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
#21 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('AppManager')
#22 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(1731): OC\ServerContainer->query('AppManager')
#23 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(343): OC\Server->getAppManager()
#24 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(114): OC_App::getEnabledApps()
#25 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/base.php(640): OC_App::loadApps(Array)
#26 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/base.php(1056): OC::init()
#27 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/console.php(46): require_once('/nix/store/i2xy...')
#28 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/occ(11): require_once('/nix/store/i2xy...')
#29 {main}

Next Doctrine\DBAL\Driver\PDOException: SQLSTATE[HY000]: General error: 1 no such table: oc_appconfig in /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Driver/PDOConnection.php:109
Stack trace:
#0 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Connection.php(935): Doctrine\DBAL\Driver\PDOConnection->query('SELECT * FROM "...')
#1 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/DB/Connection.php(195): Doctrine\DBAL\Connection->executeQuery('SELECT * FROM "...', Array, Array, NULL)
#2 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Query/QueryBuilder.php(219): OC\DB\Connection->executeQuery('SELECT * FROM "...', Array, Array)
#3 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/DB/QueryBuilder/QueryBuilder.php(214): Doctrine\DBAL\Query\QueryBuilder->execute()
#4 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppConfig.php(316): OC\DB\QueryBuilder\QueryBuilder->execute()
#5 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppConfig.php(94): OC\AppConfig->loadConfigValues()
#6 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppConfig.php(272): OC\AppConfig->getApps()
#7 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(882): OC\AppConfig->getValues(false, 'installed_versi...')
#8 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(501): OC_App::getAppVersions()
#9 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\Server->OC\{closure}(Object(OC\Server))
#10 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('OC\\Memcache\\Fac...')
#11 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppFramework/Utility/SimpleContainer.php(165): OC\ServerContainer->query('OC\\Memcache\\Fac...')
#12 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
#13 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('MemCacheFactory')
#14 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(1541): OC\ServerContainer->query('MemCacheFactory')
#15 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(697): OC\Server->getMemCacheFactory()
#16 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\Server->OC\{closure}(Object(OC\Server))
#17 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('OC\\App\\AppManag...')
#18 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppFramework/Utility/SimpleContainer.php(165): OC\ServerContainer->query('OC\\App\\AppManag...')
#19 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
#20 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('AppManager')
#21 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(1731): OC\ServerContainer->query('AppManager')
#22 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(343): OC\Server->getAppManager()
#23 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(114): OC_App::getEnabledApps()
#24 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/base.php(640): OC_App::loadApps(Array)
#25 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/base.php(1056): OC::init()
#26 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/console.php(46): require_once('/nix/store/i2xy...')
#27 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/occ(11): require_once('/nix/store/i2xy...')
#28 {main}

Next Doctrine\DBAL\Exception\TableNotFoundException: An exception occurred while executing 'SELECT * FROM "oc_appconfig"':

SQLSTATE[HY000]: General error: 1 no such table: oc_appconfig in /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Driver/AbstractSQLiteDriver.php:63
Stack trace:
#0 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/DBALException.php(184): Doctrine\DBAL\Driver\AbstractSQLiteDriver->convertException('An exception oc...', Object(Doctrine\DBAL\Driver\PDOException))
#1 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/DBALException.php(158): Doctrine\DBAL\DBALException::wrapException(Object(Doctrine\DBAL\Driver\PDOSqlite\Driver), Object(Doctrine\DBAL\Driver\PDOException), 'An exception oc...')
#2 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Connection.php(938): Doctrine\DBAL\DBALException::driverExceptionDuringQuery(Object(Doctrine\DBAL\Driver\PDOSqlite\Driver), Object(Doctrine\DBAL\Driver\PDOException), 'SELECT * FROM "...', Array)
#3 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/DB/Connection.php(195): Doctrine\DBAL\Connection->executeQuery('SELECT * FROM "...', Array, Array, NULL)
#4 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Query/QueryBuilder.php(219): OC\DB\Connection->executeQuery('SELECT * FROM "...', Array, Array)
#5 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/DB/QueryBuilder/QueryBuilder.php(214): Doctrine\DBAL\Query\QueryBuilder->execute()
#6 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppConfig.php(316): OC\DB\QueryBuilder\QueryBuilder->execute()
#7 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppConfig.php(94): OC\AppConfig->loadConfigValues()
#8 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppConfig.php(272): OC\AppConfig->getApps()
#9 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(882): OC\AppConfig->getValues(false, 'installed_versi...')
#10 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(501): OC_App::getAppVersions()
#11 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\Server->OC\{closure}(Object(OC\Server))
#12 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('OC\\Memcache\\Fac...')
#13 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppFramework/Utility/SimpleContainer.php(165): OC\ServerContainer->query('OC\\Memcache\\Fac...')
#14 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
#15 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('MemCacheFactory')
#16 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(1541): OC\ServerContainer->query('MemCacheFactory')
#17 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(697): OC\Server->getMemCacheFactory()
#18 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\Server->OC\{closure}(Object(OC\Server))
#19 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('OC\\App\\AppManag...')
#20 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/AppFramework/Utility/SimpleContainer.php(165): OC\ServerContainer->query('OC\\App\\AppManag...')
#21 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
#22 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/ServerContainer.php(125): Pimple\Container->offsetGet('AppManager')
#23 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/Server.php(1731): OC\ServerContainer->query('AppManager')
#24 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(343): OC\Server->getAppManager()
#25 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/private/legacy/app.php(114): OC_App::getEnabledApps()
#26 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/base.php(640): OC_App::loadApps(Array)
#27 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/lib/base.php(1056): OC::init()
#28 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/console.php(46): require_once('/nix/store/i2xy...')
#29 /nix/store/i2xyg2ba0pkiwckm0q6w76skiz93m6vg-nextcloud-16.0.4/occ(11): require_once('/nix/store/i2xy...')


```
I am the single user of this nextcloud instance so it doesn't matter much. I wanted to share the error in case it was useful. Otherwise I wondered how I could fix it ? I thought about removing the nextcloud module and enabling it again so that it appears as a fresh install. But I am not sure it won't reuse the old state (aka "database").

cc @flokli @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67323
