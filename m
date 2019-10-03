From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: fix postgresql/redis test
Date: Thu, 03 Oct 2019 06:01:00 +0000
Message-ID: <68441.c537800542@nixpkgs.nixlore.dev>
In-Reply-To: <68441@nixpkgs.nixlore.dev>
References: <68441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68441#issuecomment-537800542
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Current Failure :(
```
3.9/bin/php -c /nix/store/byhjdjvfa11ymah191qcykdlr5iph83x-php.ini occ config:system:set memcache.locking --value \OC\Memcache\Redis --type string
nextcloud# [  677.983812] sudo[1603]: pam_unix(sudo:session): session opened for user nextcloud by (uid=0)
nextcloud# [  680.283712] sudo[1603]: pam_unix(sudo:session): session closed for user nextcloud
nextcloud: exit status 1
nextcloud: output: System config value redis => host set to string /var/run/redis/redis.sock
System config value redis => port set to integer 0
System config value memcache.local set to string \OC\Memcache\Redis
An unhandled exception has been thrown:
RedisException: Redis server went away in /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/private/Memcache/Redis.php:54
Stack trace:
#0 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/private/Memcache/Redis.php(54): Redis->get('40f5fd180ff279c...')
#1 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/private/App/InfoParser.php(57): OC\Memcache\Redis->get('/var/lib/nextcl...')
#2 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/private/App/AppManager.php(397): OC\App\InfoParser->parse('/var/lib/nextcl...')
#3 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/private/legacy/app.php(550): OC\App\AppManager->getAppInfo('files', false, NULL)
#4 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/private/AppFramework/App.php(66): OC_App::getAppInfo('files')
#5 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/private/legacy/app.php(235): OC\AppFramework\App::buildAppNamespace('files')
#6 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/private/legacy/app.php(119): OC_App::registerAutoloading('files', '/var/lib/nextcl...')
#7 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/base.php(640): OC_App::loadApps(Array)
#8 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/lib/base.php(1056): OC::init()
#9 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/console.php(46): require_once('/nix/store/grn4...')
#10 /nix/store/grn44xcvqlbmvz32ql7vmg6wh9ql66h3-nextcloud-16.0.5/occ(11): require_once('/nix/store/grn4...')
#11 {main}
(19.91 seconds)
error: Attempt to end element "line" with "nest" tag at /nix/store/6ngv6mgfrjxf93yfrzxpra2wy7dzxcym-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 56.
(682.54 seconds)
Attempt to end element "line" with "nest" tag at /nix/store/6ngv6mgfrjxf93yfrzxpra2wy7dzxcym-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 56.
cleaning up
killing nextcloud (pid 597)
killing client (pid 609)
(0.00 seconds)
Attempt to end element "line" with "logfile" tag at /nix/store/6ngv6mgfrjxf93yfrzxpra2wy7dzxcym-nixos-test-driver/lib/perl5/site_perl/Logger.pm line 28.
END failed--call queue aborted, <__ANONIO__> line 20507.
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/z2h2lb5qqnk118gav9c6hlcsqj575xjj-vm-test-run-nextcloud-with-postgresql-and-redis.drv' failed with exit code 22
error: build of '/nix/store/z2h2lb5qqnk118gav9c6hlcsqj575xjj-vm-test-run-nextcloud-with-postgresql-and-redis.drv' failed
```
