From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: home parameter breaks nextcloud
Date: Wed, 25 Mar 2020 00:03:30 +0000
Message-ID: <81623.c603566950@nixpkgs.nixlore.dev>
In-Reply-To: <81623@nixpkgs.nixlore.dev>
References: <81623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81623#issuecomment-603566950
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nextcloud: must succeed: curl -sSf http://nextcloud/login
nextcloud # [   31.025491] nginx[747]: 2020/03/25 00:01:19 [error] 751#751: *1 FastCGI sent in stderr: "PHP message: PHP Warning:  fileperms(): stat failed for /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/data/nextcloud.log in /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/lib/private/Log/File.php on line 83PHP message: {"reqId":"jdEBAnfH3JpRDRo1sRS4","level":3,"time":"2020-03-25T00:01:19+00:00","remoteAddr":"127.0.0.1","user":"--","app":"PHP","method":"GET","url":"/login","message":"touch(): Unable to create file /home/nextcloud/config/config.php because Permission denied at /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/lib/private/Config.php#241","userAgent":"curl/7.68.0","version":""}PHP message: PHP Warning:  fileperms(): stat failed for /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/data/nextcloud.log in /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/lib/private/Log/File.php on line 83PHP message: {"reqId":"jdEBAnfH3JpRDRo1sRS4","level":3,"time":"2020-03-25T00:01:19+00:00","remoteAddr":"127.0.0.1","user":"--","app":"PHP","method":"GET","url":"/login","message":"fopen(/home/nextcloud/config/config.php): failed to open stream: Permission denied at /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/lib/private/Config.php#242","userAgent":"curl/7.68.0","version":""}PHP message: PHP Warning:  fileperms(): stat failed for /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/data/nextcloud.log in /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/lib/private/Log/File.php on line 83PHP message: {"reqId":"jdEBAnfH3JpRDRo1sRS4","level":3,"time":"2020-03-25T00:01:19+00:00","remoteAddr":"127.0.0.1","user":"--","app":"PHP","method":"GET","url":"/login","message":"chmod(): No such file or directory at /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/lib/private/Config.php#245","userAgent":"curl/7.68.0","version":""}PHP message: PHP Warning:  fileperms(): stat failed for /nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/data/nextcloud.logcurl: (22) The requested URL returned error: 500 Internal Server Error
nextcloud #
nextcloud # [   31.059299] nginx[747]: 2020/03/25 00:01:19 [error] 751#751: *1 FastCGI sent in stderr: "-nextcloud-18.0.1/lib/private/Log/File.php#83","userAgent":"curl/7.68.0","version":""}PHP message: {"reqId":"jdEBAnfH3JpRDRo1sRS4","level":3,"time":"2020-03-25T00:01:19+00:00","remoteAddr":"127.0.0.1","user":"--","app":"index","method":"GET","url":"/login","message":{"Exception":"Doctrine\\DBAL\\DBALException","Message":"Failed to connect to the database: An exception occurred in driver: SQLSTATE[HY000] [14] unable to open database file","Code":0,"Trace":[{"file":"/nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Connection.php","line":1040,"function":"connect","class":"OC\\DB\\Connection","type":"->","args":[]},{"file":"/nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/lib/private/DB/Connection.php","line":220,"function":"executeUpdate","class":"Doctrine\\DBAL\\Connection","type":"->","args":["PRAGMA read_uncommitted = 1",[],[]]},{"file":"/nix/store/yj5qh2nqpyb91xpnapqpfbfcrdd47i99-nextcloud-18.0.1/3rdparty/doctrine/dbal/lib/Doctrine/DBAL/Connection.php","line":683,"function":"executeUpdate","class":"OC\\DB\\Connection" while reading response header from upstream, client: 127.0.0.1, server: nextcloud, request: "GET /login HTTP/1.1", upstream: "fastcgi://unix:/run/phpfpm/nextcloud.sock:", host: "nextcloud"
nextcloud: output:
error: command `curl -sSf http://nextcloud/login` failed (exit code 22)
cleaning up
killing client (pid 9)
killing nextcloud (pid 21)
(0.00 seconds)
builder for '/nix/store/675f723j8v94yc23z6a2wgkprzmy5ff5-vm-test-run-nextcloud-basic.drv' failed with exit code 1
error: build of '/nix/store/675f723j8v94yc23z6a2wgkprzmy5ff5-vm-test-run-nextcloud-basic.drv' failed
```

Still failing
