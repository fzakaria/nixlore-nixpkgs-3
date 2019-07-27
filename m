From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Sat, 27 Jul 2019 12:52:08 +0000
Message-ID: <65469.c515681895@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-515681895
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current build state `nix-build -A cnijfilter_3_80`:
```
...
make[1]: Entering directory '/build/source/cngpijmon/cnijnpr'
make  all-recursive
make[2]: Entering directory '/build/source/cngpijmon/cnijnpr'
Making all in cnijnpr
make[3]: Entering directory '/build/source/cngpijmon/cnijnpr/cnijnpr'
gcc -DHAVE_CONFIG_H -I. -I..     -O2 -MT cnijnpr.o -MD -MP -MF .deps/cnijnpr.Tpo -c -o cnijnpr.o cnijnpr.c
cnijnpr.c: In function 'main':
cnijnpr.c:146:9: warning: implicit declaration of function 'write'; did you mean 'fwrite'? [-Wimplicit-function-declaration]
  wrtn = write(fd, buf, STATUS_BUF);
         ^~~~~
         fwrite
cnijnpr.c:147:2: warning: implicit declaration of function 'sleep' [-Wimplicit-function-declaration]
  sleep(1);
  ^~~~~
cnijnpr.c:251:13: warning: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
    r_size = read(fdusb, buf3, BUFSZ);
             ^~~~
             fread
cnijnpr.c:266:7: warning: implicit declaration of function 'usleep'; did you mean 'fseek'? [-Wimplicit-function-declaration]
       usleep(10000);
       ^~~~~~
       fseek
cnijnpr.c:309:5: warning: implicit declaration of function 'close'; did you mean 'pclose'? [-Wimplicit-function-declaration]
     close(fdusb);
     ^~~~~
     pclose
cnijnpr.c: In function 'get_printer_devid':
cnijnpr.c:587:12: warning: type of 'fdusb' defaults to 'int' [-Wimplicit-int]
 static int get_printer_devid(fdusb)
            ^~~~~~~~~~~~~~~~~
mv -f .deps/cnijnpr.Tpo .deps/cnijnpr.Po
gcc  -O2 -L../../../com/libs_bin64 -L../../../lgmon/src  -o cnijnpr cnijnpr.o -lcnnet -lbscc2sts -ldl
/nix/store/mgdjnsrkqgmxqjaqaxgqyqm7fwyi96fk-binutils-2.31.1/bin/ld: cannot find -lbscc2sts
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:337: cnijnpr] Error 1
make[3]: Leaving directory '/build/source/cngpijmon/cnijnpr/cnijnpr'
make[2]: *** [Makefile:353: all-recursive] Error 1
make[2]: Leaving directory '/build/source/cngpijmon/cnijnpr'
make[1]: *** [Makefile:294: all] Error 2
make[1]: Leaving directory '/build/source/cngpijmon/cnijnpr'
make: *** [Makefile:9: all] Error 1
builder for '/nix/store/kcggy4crb85z0swdh288dh7cnv9sch3r-cnijfilter-3.80.drv' failed with exit code 2
error: build of '/nix/store/kcggy4crb85z0swdh288dh7cnv9sch3r-cnijfilter-3.80.drv' failed
```
