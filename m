From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix php-config header file paths
Date: Sun, 23 Apr 2017 13:09:21 +0000
Message-ID: <24648.c296442208@nixpkgs.nixlore.dev>
In-Reply-To: <24648@nixpkgs.nixlore.dev>
References: <24648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24648#issuecomment-296442208
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Concerning the point about php-embed, there was a comment in the derivation code that said that uWSGI needed php to contain the configure paths. I have built uwsgi with php using my patch, and am running it without any problems, so perhaps it is no longer the case that uWSGI needs the configure info.

That comment was mine - I tried your PR and I get these compile errors (again):
```log
*** uWSGI is ready, launch it with ./uwsgi ***
using profile: buildconf/nixos.ini
detected include path: ['/nix/store/p44wyjqcmb8ldjj3yxjf9v3d4ml6k29x-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/include', '/nix/store/p44wyjqcmb8ldjj3yxjf9v3d4ml6k29x-gcc-5.4.0/include', '/nix/store/p44wyjqcmb8ldjj3yxjf9v3d4ml6k29x-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/include-fixed', '/nix/store/hrgvzzs1j58cr0ngb7awjxad1lp2zrqh-glibc-2.25-dev/include']
*** uWSGI building and linking plugin plugins/python ***
[gcc] /nix/store/6d8p7gi1603lqp5ahrly5l08ldzhjix7-uwsgi-2.0.14/lib/uwsgi/python3_plugin.so
build time: 7 seconds
*** python3 plugin built and available in /nix/store/6d8p7gi1603lqp5ahrly5l08ldzhjix7-uwsgi-2.0.14/lib/uwsgi/python3_plugin.so ***
/nix/store/9nr5wrxaiw43f7a6rgj3xxz5gzkf4yvy-php-7.1.2/bin/php-config: line 20: out: command not found
/nix/store/9nr5wrxaiw43f7a6rgj3xxz5gzkf4yvy-php-7.1.2/bin/php-config: line 20: out: command not found
/nix/store/9nr5wrxaiw43f7a6rgj3xxz5gzkf4yvy-php-7.1.2/bin/php-config: line 20: out: command not found
/nix/store/9nr5wrxaiw43f7a6rgj3xxz5gzkf4yvy-php-7.1.2/bin/php-config: line 20: out: command not found
In file included from plugins/php/php_plugin.c:1:0:
plugins/php/common.h:1:17: fatal error: php.h: No such file or directory
compilation terminated.
In file included from plugins/php/session.c:1:0:
plugins/php/common.h:1:17: fatal error: php.h: No such file or directory
compilation terminated.
using profile: buildconf/nixos.ini
detected include path: ['/nix/store/p44wyjqcmb8ldjj3yxjf9v3d4ml6k29x-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/include', '/nix/store/p44wyjqcmb8ldjj3yxjf9v3d4ml6k29x-gcc-5.4.0/include', '/nix/store/p44wyjqcmb8ldjj3yxjf9v3d4ml6k29x-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0/include-fixed', '/nix/store/hrgvzzs1j58cr0ngb7awjxad1lp2zrqh-glibc-2.25-dev/include']
*** uWSGI building and linking plugin plugins/php ***
[gcc] /nix/store/6d8p7gi1603lqp5ahrly5l08ldzhjix7-uwsgi-2.0.14/lib/uwsgi/php_plugin.so
*** unable to build php plugin ***
```

I remember that I tracked the issue of the missing `php.h` down to uwsgi trying to access the libraries PHP was built with and failing because of the paths being unset. I spent a few hours trying to fix and could not find a different solution 😃
