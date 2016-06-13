From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Now builds on darwin
Date: Mon, 13 Jun 2016 16:29:32 +0000
Message-ID: <16078.c225634674@nixpkgs.nixlore.dev>
In-Reply-To: <16078@nixpkgs.nixlore.dev>
References: <16078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16078#issuecomment-225634674
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed a fix https://github.com/mpscholten/nixpkgs/commit/d1219ba68fddab1a0a714a999ae192bc8dfe722e Now the configure script is not failing anymore (tested on NixOS). But I'm running into a compiler error now:
```
/nix/store/hbgd7mbpylfz6zxj5bkdyi07yag77b8l-bash-4.3-p42/bin/bash /tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/libtool --silent --preserve-dup-deps --mode=compile gcc -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/ext/fileinfo/libmagic -Iext/fileinfo/ -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/ext/fileinfo/ -DPHP_ATOM_INC -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/include -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/main -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22 -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/ext/date/lib -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/ext/ereg/regex -I/nix/store/dyhqw9vjsrcanb8wpml90m1j0irngqa9-libxml2-2.9.4-dev/include/libxml2 -I/nix/store/d4yf3l1inihrha1q8l50k47kjrn5vlgs-openssl-1.0.2h-dev/include -I/nix/store/k3d957g2iavcnvwzfj076wr6rzb2ihr1-zlib-1.2.8-dev/include -I/nix/store/j7513857si99axq0s4bcg40a3mqgv2l3-curl-7.47.1-dev/include -I/nix/store/qsc0ig9b8y8k6xaa3asi27n2pd54vfdl-libjpeg-turbo-1.4.2-dev/include -I/nix/store/6a6hfdcnb0ppm32a8vj4cnlzaqsvrdrk-libpng-apng-1.6.21-dev/include -I/nix/store/zchrkn1jndyr23caag14713596b02sr4-freetype-2.6.2-dev/include/freetype2 -I/nix/store/a5xr6rm9r4waxbgl72jayh7srw98jrk8-gettext-0.19.7/include -I/nix/store/r581bp9mjyb3dl3x5c17yhngfbwjklff-gmp-6.1.0-dev/include -I/nix/store/dp27jfbppv4gwmpn7mg7w1ffdfipzifn-uw-imap-2007f/include -I/nix/store/3g29fhm5pykrzjnh1af9ic8imxcl6ils-icu4c-56.1/include -I/nix/store/fkhcirsyn7pcj5xfpr9lyfdc7xbcykrh-openldap-2.4.44-dev/include -I/nix/store/qbwmm8cz6rqsmrd7ii05fg2hq6my7l5b-cyrus-sasl-2.1.26-dev/include -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/ext/mbstring/oniguruma -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/ext/mbstring/libmbfl -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/ext/mbstring/libmbfl/mbfl -I/nix/store/pvff5ak86affinvql3i8ic9iw28cfwlx-libmcrypt-2.5.8/include -I/nix/store/sqwking3llbh4g7xc9n0c85hhxf5kqps-freetds-0.91/include -I/nix/store/84wwj0spyxsf7q4wmdfvgsg5s3q6z4g2-mariadb-10.1.9-lib/include/mysql -I/nix/store/84wwj0spyxsf7q4wmdfvgsg5s3q6z4g2-mariadb-10.1.9-lib/include/mysql/.. -I/nix/store/ijg4jvw58bjis69mdsc85y4c88rcmv3f-postgresql-9.5.3/include -I/nix/store/b80a98jf0d4vcx6q15jaiks8f2yk784n-sqlite-3.12.2-dev/include -I/nix/store/jnnza76qp6z27a250jd3p3j35w7v4rd4-readline-6.3p08-dev/include -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/ext/zip/lib -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/TSRM -I/tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/Zend    -I/usr/include -g -O2 -fvisibility=hidden  -c /tmp/nix-build-php-5.6.22.drv-1/php-5.6.22/ext/fileinfo/libmagic/apprentice.c -o ext/fileinfo/libmagic/apprentice.lo
gcc: internal compiler error: Killed (program cc1)
Please submit a full bug report,
with preprocessed source if appropriate.
See <http://gcc.gnu.org/bugs.html> for instructions.
Makefile:843: recipe for target 'ext/fileinfo/libmagic/apprentice.lo' failed
make: *** [ext/fileinfo/libmagic/apprentice.lo] Error 1
note: keeping build directory ‘/tmp/nix-build-php-5.6.22.drv-1’
builder for ‘/nix/store/xkxswd1iv5kkqz3h7ixa39djhnry195i-php-5.6.22.drv’ failed with exit code 2
error: build of ‘/nix/store/xkxswd1iv5kkqz3h7ixa39djhnry195i-php-5.6.22.drv’ failed
```
