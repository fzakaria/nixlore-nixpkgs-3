From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: support custom ld
Date: Mon, 08 Jan 2018 01:18:42 +0000
Message-ID: <33580.c355869049@nixpkgs.nixlore.dev>
In-Reply-To: <33580@nixpkgs.nixlore.dev>
References: <33580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33580#issuecomment-355869049
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`release-small` using gold has only 4 additional failures! :grin:

* mono (via libgdiplus)
```
libtool: link: gcc -g -O2 -pthread -o .libs/testgdi testgdi.o  ../src/.libs/libgdiplus.so -lpthread /nix/store/86k0fajpxc4jzg0lzsif0xzc0s7fi6cs-fontconfig-2.12.1-lib/lib/libfontconfig.so -pthread -Wl,-rpath -Wl,/nix/store/63nyakkv0m4r1fw85wdqy7mv52yjywgf-libgdiplus-2.10.9/lib -Wl,-rpath -Wl,/nix/store/86k0fajpxc4jzg0lzsif0xzc0s7fi6cs-fontconfig-2.12.1-lib/lib
testgdi.c:46: error: undefined reference to 'XClearWindow'
testgdi.c:72: error: undefined reference to 'g_utf8_to_utf16'
testgdi.c:77: error: undefined reference to 'g_free'
testgdi.c:83: error: undefined reference to 'g_utf8_to_utf16'
testgdi.c:88: error: undefined reference to 'g_free'
testgdi.c:94: error: undefined reference to 'g_utf8_to_utf16'
testgdi.c:99: error: undefined reference to 'g_free'
testgdi.c:105: error: undefined reference to 'g_utf8_to_utf16'
testgdi.c:110: error: undefined reference to 'g_free'
testgdi.c:120: error: undefined reference to 'g_print'
testgdi.c:118: error: undefined reference to 'g_print'
testgdi.c:109: error: undefined reference to 'g_print'
testgdi.c:107: error: undefined reference to 'g_print'
testgdi.c:134: error: undefined reference to 'XOpenDisplay'
testgdi.c:165: error: undefined reference to 'XCreateSimpleWindow'
testgdi.c:169: error: undefined reference to 'XStringToKeysym'
testgdi.c:169: error: undefined reference to 'XKeysymToKeycode'
testgdi.c:171: error: undefined reference to 'XSelectInput'
testgdi.c:176: error: undefined reference to 'XMapWindow'
testgdi.c:191: error: undefined reference to 'XNextEvent'
testgdi.c:182: error: undefined reference to 'XDestroyWindow'
testgdi.c:149: error: undefined reference to 'XCloseDisplay'
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:310: testgdi] Error 1
make[2]: Leaving directory '/build/libgdiplus-2.10.9/tests'
make[1]: *** [Makefile:374: all-recursive] Error 1
make[1]: Leaving directory '/build/libgdiplus-2.10.9'
make: *** [Makefile:279: all] Error 2
builder for '/nix/store/lxnxgvk35byg82mb6myg027xvk2a394z-libgdiplus-2.10.9.drv' failed with exit code 2
```
* grub:
```
checking if C symbols get an underscore after compilation... no
checking whether objcopy works for absolute addresses... configure: error: gcc cannot link at address 7C00
builder for '/nix/store/54v24qaxipwwin07av5aqpaws17gsn11-grub-0.97-patch-1.12.drv' failed with exit code 1
```
* mysql
```
/nix/store/p33cbv59w9sxyj8a7q0gg7ikaprbbcyq-binutils-2.28.1/bin/ld: error: mariadbclient.def:1:9: invalid use of VERSION in input file
/nix/store/p33cbv59w9sxyj8a7q0gg7ikaprbbcyq-binutils-2.28.1/bin/ld: error: mariadbclient.def:254:9: invalid use of VERSION in input file
collect2: error: ld returned 1 exit status
make[2]: *** [libmariadb/libmariadb/CMakeFiles/libmariadb.dir/build.make:138: libmariadb/libmariadb/libmariadb.so.3] Error 1
make[1]: *** [CMakeFiles/Makefile2:1614: libmariadb/libmariadb/CMakeFiles/libmariadb.dir/all] Error 2
```
* ssmtp
```
gcc -o ssmtp ssmtp.o arpadate.o base64.o xgethostname.o -lnsl  -lssl -DSTDC_HEADERS=1 -DHAVE_LIMITS_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYSLOG_H=1 -DHAVE_UNISTD_H=1 -DHAVE_LIBNSL=1 -DRETSIGTYPE=void -DHAVE_VPRINTF=1 -DHAVE_GETHOSTNAME=1 -DHAVE_SOCKET=1 -DHAVE_STRDUP=1 -DHAVE_STRSTR=1 -DREWRITE_DOMAIN=1 -DHAVE_SSL=1  -DSSMTPCONFDIR=\"/etc/ssmtp\" -DCONFIGURATION_FILE=\"/etc/ssmtp/ssmtp.conf\" -DREVALIASES_FILE=\"/etc/ssmtp/revaliases\"  -g -O2 -Wall
ssmtp.c:1284: error: undefined reference to 'X509_free'
collect2: error: ld returned 1 exit status
make: *** [Makefile:81: ssmtp] Error 1
```
