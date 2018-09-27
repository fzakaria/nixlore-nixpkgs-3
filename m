From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Thu, 27 Sep 2018 00:27:09 +0000
Message-ID: <47159.c424913980@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-424913980
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When it's not broken, `occ upgrade` will just say "Nextcloud is already latest version" in case there's nothing to do.

However, actually doing an upgrade from Nextcloud 14.0.0 to 14.0.1 did fail:

```
Sep 26 23:33:56 nextcloud sudo[243]:     root : TTY=unknown ; PWD=/nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1 ; USER=nextcloud ; ENV=NEXTCLOUD_CONFIG_DIR=/var/lib/nextcloud/config ; COMMAND=/nix/store/ywmar97da0pnw9nydb66441qspgyrlj7-php-7.1.22/bin/php -c /nix/store/z2qlchqg2mp1wndb2aw2v19yfkljmbhh-php.ini occ upgrade
Sep 26 23:33:56 nextcloud sudo[243]: pam_unix(sudo:session): session opened for user nextcloud by (uid=0)
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: An unhandled exception has been thrown:
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: OCP\AppFramework\QueryException: Could not resolve defaultTokenProvider! Class defaultTokenProvider does not exist in /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php:110
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: Stack trace:
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #0 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(125): OC\AppFramework\Utility\SimpleContainer->resolve('defaultTokenPro...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #1 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/ServerContainer.php(132): OC\AppFramework\Utility\SimpleContainer->query('defaultTokenPro...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #2 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(81): OC\ServerContainer->query('defaultTokenPro...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #3 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(104): OC\AppFramework\Utility\SimpleContainer->buildClass(Object(ReflectionClass))
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #4 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(125): OC\AppFramework\Utility\SimpleContainer->resolve('OC\\Authenticati...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #5 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/ServerContainer.php(132): OC\AppFramework\Utility\SimpleContainer->query('OC\\Authenticati...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #6 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(171): OC\ServerContainer->query('OC\\Authenticati...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #7 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #8 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(123): Pimple\Container->offsetGet('OC\\Authenticati...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #9 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/ServerContainer.php(132): OC\AppFramework\Utility\SimpleContainer->query('OC\\Authenticati...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #10 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/Server.php(364): OC\ServerContainer->query('OC\\Authenticati...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #11 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\Server->OC\{closure}(Object(OC\Server))
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #12 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(123): Pimple\Container->offsetGet('OCP\\IUserSessio...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #13 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/ServerContainer.php(132): OC\AppFramework\Utility\SimpleContainer->query('OCP\\IUserSessio...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #14 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(171): OC\ServerContainer->query('OCP\\IUserSessio...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #15 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #16 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(123): Pimple\Container->offsetGet('UserSession')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #17 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/ServerContainer.php(132): OC\AppFramework\Utility\SimpleContainer->query('UserSession')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #18 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/Server.php(1408): OC\ServerContainer->query('UserSession')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #19 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/Server.php(683): OC\Server->getUserSession()
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #20 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/3rdparty/pimple/pimple/src/Pimple/Container.php(118): OC\Server->OC\{closure}(Object(OC\Server))
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #21 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(123): Pimple\Container->offsetGet('OC\\App\\AppManag...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #22 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/ServerContainer.php(132): OC\AppFramework\Utility\SimpleContainer->query('OC\\App\\AppManag...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #23 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(171): OC\ServerContainer->query('OC\\App\\AppManag...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #24 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/3rdparty/pimple/pimple/src/Pimple/Container.php(114): OC\AppFramework\Utility\SimpleContainer->OC\AppFramework\Utility\{closure}(Object(OC\Server))
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #25 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/AppFramework/Utility/SimpleContainer.php(123): Pimple\Container->offsetGet('AppManager')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #26 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/ServerContainer.php(132): OC\AppFramework\Utility\SimpleContainer->query('AppManager')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #27 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/Server.php(1703): OC\ServerContainer->query('AppManager')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #28 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/legacy/app.php(342): OC\Server->getAppManager()
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #29 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/private/legacy/app.php(113): OC_App::getEnabledApps()
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #30 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/base.php(654): OC_App::loadApps(Array)
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #31 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/lib/base.php(1068): OC::init()
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #32 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/console.php(46): require_once('/nix/store/i36c...')
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #33 /nix/store/i36cj7xdk3jq9q8xdg07hv4w0j123fmf-nextcloud-14.0.1/occ(11): require_once('/nix/store/i36c...')
Sep 26 23:33:56 nextcloud sudo[243]: pam_unix(sudo:session): session closed for user nextcloud
Sep 26 23:33:56 nextcloud f3cizv9j3s819i3jd02bv93iwqggc0wk-unit-script-nextcloud-setup-start[228]: #34 {main}
Sep 26 23:33:56 nextcloud systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Sep 26 23:33:56 nextcloud systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Sep 26 23:33:56 nextcloud systemd[1]: Failed to start nextcloud-setup.service.
```
This still happens after manually having upgraded to 14.0.1 from the web interface.
 
This might be the same issue as https://github.com/nextcloud/server/issues/11225


Regarding sendmail:
Discovery works, but for some reason, `/usr/sbin/sendmail` is still being passed to `\Swift_SendmailTransport`:  used. I filed https://github.com/nextcloud/server/pull/11404 to fix that.
With that one applied, sendmail works.
