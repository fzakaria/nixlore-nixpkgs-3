From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Fri, 17 Apr 2020 07:58:12 +0000
Message-ID: <85026.c615103190@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615103190
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @etu with this configuration:
>
> ```
> { config, pkgs, ... }:
> let
>   phpinfo = pkgs.writeTextDir "www/info.php" ''
>     <?php
>       phpinfo();
>     ?>
>   '';
>   php73-test = pkgs.php73.withExtensions (e: pkgs.php73.enabledExtensions ++ [ e.apcu e.imagick e.memcached e.event e.protobuf]);
> 
> in {
>   services.unit = {
>     enable = true;
>     package = pkgs.unit;
>     config = ''
>       {
>         "listeners": {
>           "*:8373": {
>             "application": "php_73"
>           }
>         },
>         "applications": {
>           "php_73": {
>             "type": "php 7.3",
>             "processes": 1,
>             "user": "nginx",
>             "group": "nginx",
>             "root": "${phpinfo}/www",
>             "index": "info.php",
>             "options": {
>               "file": "${php73-test}/lib/custom-php.ini",
>               "admin": {
>                 "max_execution_time": "30",
>                 "max_input_time": "30",
>                 "display_errors": "on",
>                 "display_startup_errors": "on",
>               }
>             }
>           }
>         }
>       }
>     '';
>   };
> ```
>
> Error load library
>
> ```
> 2020/04/17 10:30:32 [notice] 4767#4767 php message: PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/0npqwzd0xv43rh7lwkma3i5iqyvvsj93-php-zip-7.3.16/lib/php/e xtensions/zip.so' (tried: /nix/store/0npqwzd0xv43rh7lwkma3i5iqyvvsj93-php-zip-7.3.16/lib/php/extensions/zip.so (/nix/store/0npqwzd0xv43rh7lwkma3i5iqyvvsj93-php-zip-7.3.16/lib/php/ extensions/zip.so: undefined symbol: executor_globals_id), /nix/store/1wm7vgkl1m2hdrr54zd0y6q4i3giwpd7-php-7.3.16/lib/php/extensions//nix/store/0npqwzd0xv43rh7lwkma3i5iqyvvsj93-ph p-zip-7.3.16/lib/php/extensions/zip.so.so (/nix/store/1wm7vgkl1m2hdrr54zd0y6q4i3giwpd7-php-7.3.16/lib/php/extensions//nix/store/0npqwzd0xv43rh7lwkma3i5iqyvvsj93-php-zip-7.3.16/lib /php/extensions/zip.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
> 2020/04/17 10:30:32 [notice] 4767#4767 php message: PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/5z3v06cdl6yw8j7cy46zpqc1mchl61hx-php-zlib-7.3.16/lib/php/ extensions/zlib.so' (tried: /nix/store/5z3v06cdl6yw8j7cy46zpqc1mchl61hx-php-zlib-7.3.16/lib/php/extensions/zlib.so (/nix/store/5z3v06cdl6yw8j7cy46zpqc1mchl61hx-php-zlib-7.3.16/lib /php/extensions/zlib.so: undefined symbol: sapi_globals_id), /nix/store/1wm7vgkl1m2hdrr54zd0y6q4i3giwpd7-php-7.3.16/lib/php/extensions//nix/store/5z3v06cdl6yw8j7cy46zpqc1mchl61hx- php-zlib-7.3.16/lib/php/extensions/zlib.so.so (/nix/store/1wm7vgkl1m2hdrr54zd0y6q4i3giwpd7-php-7.3.16/lib/php/extensions//nix/store/5z3v06cdl6yw8j7cy46zpqc1mchl61hx-php-zlib-7.3.1 6/lib/php/extensions/zlib.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
> 2020/04/17 10:30:32 [notice] 4767#4767 php message: PHP Warning:  PHP Startup: Unable to load dynamic library '/nix/store/9yi0gn1d65lg5qgb5jqhbn58s7i4bvrp-php-imap-7.3.16/lib/php/ extensions/imap.so' (tried: /nix/store/9yi0gn1d65lg5qgb5jqhbn58s7i4bvrp-php-imap-7.3.16/lib/php/extensions/imap.so (/nix/store/9yi0gn1d65lg5qgb5jqhbn58s7i4bvrp-php-imap-7.3.16/lib /php/extensions/imap.so: undefined symbol: file_globals_id), /nix/store/1wm7vgkl1m2hdrr54zd0y6q4i3giwpd7-php-7.3.16/lib/php/extensions//nix/store/9yi0gn1d65lg5qgb5jqhbn58s7i4bvrp- php-imap-7.3.16/lib/php/extensions/imap.so.so (/nix/store/1wm7vgkl1m2hdrr54zd0y6q4i3giwpd7-php-7.3.16/lib/php/extensions//nix/store/9yi0gn1d65lg5qgb5jqhbn58s7i4bvrp-php-imap-7.3.1 6/lib/php/extensions/imap.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
> ```
This is _close_ to the right solution, I think. The reason this doesn't work is that you're using extensions built for another PHP. Since `unit` uses its own PHP build, it needs to expose it somehow in order to allow for overriding and building extensions for it from the `services.unit` module, which should then implement a `.phpExtensions` (or similar) which wraps `.withExtensions`. Also, for this to work properly you probably need the changes in this PR, which allow extensions to be built for the underlying PHP version...
