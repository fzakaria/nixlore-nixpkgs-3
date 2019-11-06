From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 7.4
Date: Wed, 06 Nov 2019 10:14:20 +0000
Message-ID: <72780.c550242025@nixpkgs.nixlore.dev>
In-Reply-To: <72780@nixpkgs.nixlore.dev>
References: <72780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72780#issuecomment-550242025
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without mysql:
```
builder for '/nix/store/d7bw86piycwn2g0mp092b6s0s27qnlkb-php-7.4.0RC5.drv' failed with exit code 2; last 10 log lines:
    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
  /build/php-7.4.0RC5/Zend/zend_constants.h:67:114: error: expected expression before ')' token
   #define REGISTER_MAIN_LONG_CONSTANT(name, lval, flags)  zend_register_long_constant((name), sizeof(name)-1, (lval), (flags), 0)
                                                                                                                    ^
  /build/php-7.4.0RC5/main/main.c:2205:2: note: in expansion of macro 'REGISTER_MAIN_LONG_CONSTANT'
    REGISTER_MAIN_LONG_CONSTANT("PHP_VERSION_ID", PHP_VERSION_ID, CONST_PERSISTENT | CONST_CS);
    ^~~~~~~~~~~~~~~~~~~~~~~~~~~
  /nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin/bash /build/php-7.4.0RC5/libtool --silent --preserve-dup-deps --mode=compile gcc -DZEND_ENABLE_STATIC_TSRMLS_CACHE=1 -Imain/ -I/build/php-7.4.0RC5/main/ -DPHP_ATOM_INC -I/build/php-7.4.0RC5/include -I/build/php-7.4.0RC5/main -I/build/php-7.4.0RC5 -I/nix/store/sxprfsqi2lyy99ghasxdn6yrh3wl0mxl-systemd-243-dev/include -I/nix/store/x53j9md8qyyx9r3il6nmpwhlbbnl3i9l-valgrind-3.15.0-dev/include/valgrind -I/build/php-7.4.0RC5/ext/date/lib -I/nix/store/di5wwwkj467j2x85n9xw0y1ic2g4v3a5-libxml2-2.9.9-dev/include/libxml2 -I/nix/store/rxywzw8385rv41s8byrnd4l7wd59v2cr-openssl-1.1.1d-dev/include -I/nix/store/9ppnzpfnfjrv63b6qn2bsb9pcbsglika-sqlite-3.30.0-dev/include -I/nix/store/2pxp7kn24ig52r22zfw340ji6az5c3r6-zlib-1.2.11-dev/include -I/nix/store/0f60rrpi69qlbyyj4wsbmadp7vb00ba8-curl-7.66.0-dev/include -I/nix/store/8q5821w42xx5qqyl35h5b5fha6jynpk8-gettext-0.19.8.1/include -I/nix/store/xka91njlp7ldh75v7dkhpplnzmav1r21-gmp-6.1.2-dev/include -I/nix/store/ylfixs855w67n0jbkszxima1b1aisdqp-uw-imap-2007f/include/c-client -I/nix/store/jvigvhkhcb4d0l8c6fbqpl2dlcjyrw6n-icu4c-64.2-dev/include -I/nix/store/q58hafdvfc71msc8sln15fkn6cq68cfn-openldap-2.4.48-dev/include -I/nix/store/q7xgpv656x9p7by2wd01asbakn9y1d4h-cyrus-sasl-2.1.27-dev/include -I/nix/store/27v5y8qy40kq5yhg2ki690c290avnp07-onig-6.9.3/include -I/build/php-7.4.0RC5/ext/mbstring/libmbfl -I/build/php-7.4.0RC5/ext/mbstring/libmbfl/mbfl -I/nix/store/kxpx04xnw32667mzyj6kk748gy3wn1fk-postgresql-11.5/include -I/nix/store/jixpb0kr3rf4q744hrfrasbx74rlmdxi-readline-6.3p08-dev/include -I/nix/store/4hkqn84rzqln1n85i1a2pd9fpv33gb93-libsodium-1.0.18-dev/include -I/nix/store/a3nwryn8hx0ibd4kzs1kvyyahv21zrc9-libargon2-20190702/include -I/build/php-7.4.0RC5/TSRM -I/build/php-7.4.0RC5/Zend  -D_REENTRANT -pthread  -I/usr/include -g -O2 -fvisibility=hidden -pthread -Wall -Wno-strict-aliasing -DZTS -DZEND_SIGNALS   -c /build/php-7.4.0RC5/main/output.c -o main/output.lo
  make: *** [Makefile:1706: main/main.lo] Error 1
  make: *** Waiting for unfinished jobs....
[0 built (1 failed), 0.0 MiB DL]
```
somewhere else there is an error
