From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Tue, 14 Apr 2020 08:42:48 +0000
Message-ID: <85043.c613307726@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-613307726
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am used custom phpPackage
```
  nixpkgs.overlays = [
    (self: super: {
      php = pkgs.nur.repos.izorkin.php71;
      phpPackages = pkgs.nur.repos.izorkin.php71Packages;
    })
  ];
```
With default phpPakage error:
```
[Tue Apr 14 10:53:10.042195 2020] [php7:error] [pid 731] [client 1.1.1.1:53627] PHP Fatal error:  Uncaught Error: Call to undefined function mysql_connect() in /var/data/www/classes/db/MySQL.php:51\nStack trace:\n#0 /var/data/www/classes/db/Db.php(319): MySQLCore->connect()\n#1 /var/data/www/classes/db/Db.php(239): DbCore->__construct()\n#2 /var/data/www/config/alias.php(66): DbCore::getInstance()\n#3 /var/data/www/classes/shop/Shop.php(329): pSQL()\n#4 /var/data/www/config/config.inc.php(114): ShopCore::initialize()\n#5 /var/data/www/index.php(27): require('/var/data/www/c...')\n#6 {main}\n  thrown in /var/data/www/classes/db/MySQL.php on line 51
[Tue Apr 14 11:22:46.065935 2020] [php7:error] [pid 2386] [client 1.1.1.1:63205] PHP Fatal error:  Uncaught Error: Call to undefined function mysql_connect() in /var/data/www/classes/db/MySQL.php:51\nStack trace:\n#0 /var/data/www/classes/db/Db.php(319): MySQLCore->connect()\n#1 /var/data/www/classes/db/Db.php(239): DbCore->__construct('2.2.2.2', 'askhost_sfair', 'U29xDQv6QbsH', 'askhost_sfair')\n#2 /var/data/www/config/alias.php(66): DbCore::getInstance()\n#3 /var/data/www/classes/shop/Shop.php(329): pSQL('sfair.ru')\n#4 /var/data/www/config/config.inc.php(114): ShopCore::initialize()\n#5 /var/data/www/index.php(27): require('/var/data/www/c...')\n#6 {main}\n  thrown in /var/data/www/classes/db/MySQL.php on line 51
```
Not working php mysqliSupport and mysqlndSupport

This code not worked:
```
    phpPackage =
        let
      base = pkgs.php74;
    in
      base.buildEnv {
        extensions = e: with e;
          base.enabledExtensions ++ [
            apcu redis memcached imagick
          ];
      };
```
Error:
```
building all machine configurations...
error: attribute 'override' missing, at /home/user/works/src-nix/nixpkgs/nixos/modules/services/web-servers/apache-httpd/default.nix:15:9
(use '--show-trace' to show detailed location information)
Traceback (most recent call last):
  File "/nix/store/c13kpphf02i8habpc985axw3m0n0x815-nixops-1.7/bin/..nixops-wrapped-wrapped", line 991, in <module>
    args.op()
  File "/nix/store/c13kpphf02i8habpc985axw3m0n0x815-nixops-1.7/bin/..nixops-wrapped-wrapped", line 412, in op_deploy
    max_concurrent_activate=args.max_concurrent_activate)
  File "/nix/store/c13kpphf02i8habpc985axw3m0n0x815-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1063, in deploy
    self.run_with_notify('deploy', lambda: self._deploy(**kwargs))
  File "/nix/store/c13kpphf02i8habpc985axw3m0n0x815-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1052, in run_with_notify
    f()
  File "/nix/store/c13kpphf02i8habpc985axw3m0n0x815-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1063, in <lambda>
    self.run_with_notify('deploy', lambda: self._deploy(**kwargs))
  File "/nix/store/c13kpphf02i8habpc985axw3m0n0x815-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 1003, in _deploy
    self.configs_path = self.build_configs(dry_run=dry_run, repair=repair, include=include, exclude=exclude)
  File "/nix/store/c13kpphf02i8habpc985axw3m0n0x815-nixops-1.7/lib/python2.7/site-packages/nixops/deployment.py", line 671, in build_configs
    raise Exception("unable to build all machine configurations")
Exception: unable to build all machine configurations
Time: 0h:00m:03s
```
