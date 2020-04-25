From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sat, 25 Apr 2020 06:53:51 +0000
Message-ID: <85026.c619332125@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-619332125
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With
```
  php73-unit = pkgs.php73.withExtensions ({ all, ... }: with all; [ opcache apcu imagick memcached event protobuf ]);
  php73 = pkgs.php73.withExtensions ({ all, ... }: with all; [ opcache apcu imagick memcached event protobuf ]);
```
and
```
            "options": {
              "file": "${php73-unit}/lib/php.ini",
...
            "options": {
              "file": "${php73}/lib/php.ini",
```
Error:
```
2020/04/25 09:45:28 [notice] 34869#34869 php message: PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/9ykqs2g6cvimj7fj073jxddi86wv631v-php-protobuf-3.11.2/lib/php/extensions/protobuf.so' (tried: /nix/store/9ykqs2g6cvimj7fj073jxddi86wv631v-php-protobuf-3.11.2/lib/php/extensions/protobuf.so (/nix/store/9ykqs2g6cvimj7fj073jxddi86wv631v-php-protobuf-3.11.2/lib/php/extensions/protobuf.so: undefined symbol: executor_globals_id), /nix/store/id7jvg6k2zb5dajsqrdn3z2rqqaljqdm-php-7.3.16/lib/php/extensions//nix/store/9ykqs2g6cvimj7fj073jxddi86wv631v-php-protobuf-3.11.2/lib/php/extensions/protobuf.so.so (/nix/store/id7jvg6k2zb5dajsqrdn3z2rqqaljqdm-php-7.3.16/lib/php/extensions//nix/store/9ykqs2g6cvimj7fj073jxddi86wv631v-php-protobuf-3.11.2/lib/php/extensions/protobuf.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
```
With:
```
php73-test = pkgs.unit.php.withExtensions ({ all, ... }: with all; [ opcache apcu imagick memcached event protobuf ]);
```
```
building all machine configurations...
error: attribute 'php' missing, at /home/user/works/nixops/deploy/.../nginx-unit.nix:8:16
```

I don't know how to override php-unit packages.
