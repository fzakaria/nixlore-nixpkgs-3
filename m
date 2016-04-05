From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libphp5.so fails to load into httpd
Date: Tue, 05 Apr 2016 10:08:48 +0000
Message-ID: <14351.c205740314@nixpkgs.nixlore.dev>
In-Reply-To: <14351@nixpkgs.nixlore.dev>
References: <14351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14351#issuecomment-205740314
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the error was caused because `libmysqlclient.so` can't be found in the RPATH of `libphp5.so` so I tried patching the RPATH using:

``` nix
      postFixup = lib.optionalString cfg.mysqlSupport ''
       for module in $(ls $out/modules); do
         rpath="$(patchelf --print-rpath "$out/modules/$module")"
         patchelf --set-rpath "$rpath:${mysql.lib}/lib" "$out/modules/$module"
       done
      '';
```

but that still causes the error:

```
... /nix/store/2lb7li9ji9zyxyzfjwi7ygcfjgxv11l7-php-5.6.19/modules/libphp5.so: symbol mysql_stmt_fetch, version libmysqlclient_16 not defined in file libmysqlclient.so.18 with link time reference
```

I'm confused about this error message because `mysql_stmt_fetch` seems to be in `libmysqlclient.so.18`:

```
$ nm /nix/store/zqbaayywfypvbjp43fzx3gmmgib829aa-mariadb-10.1.9-lib/lib/libmysqlclient.so.18 | grep mysql_stmt_fetch
0000000000024820 T mysql_stmt_fetch
00000000000249a0 T mysql_stmt_fetch_column
00000000000249a0 T mysql_stmt_fetch_column@libmysqlclient_16
000000000002efe0 T mysql_stmt_fetch_cont
0000000000024820 T mysql_stmt_fetch@libmysqlclient_16
000000000002ef20 T mysql_stmt_fetch_start
000000000002c650 t mysql_stmt_fetch_start_internal
```

What's the best way to debug this?
