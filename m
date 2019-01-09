From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exfat-nofuse: unbreak for 4.18 and 4.20
Date: Wed, 09 Jan 2019 10:56:43 +0000
Message-ID: <53696.c452656146@nixpkgs.nixlore.dev>
In-Reply-To: <53696@nixpkgs.nixlore.dev>
References: <53696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53696#issuecomment-452656146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

review is still running. This is one message I got:

```
builder for '/nix/store/6v0lpnglxwgjj2dwzbaz3z0d9dcv2wy2-exfat-nofuse-2018-04-16-5.0-rc1.drv' failed with exit code 2; last 10 log lines:
    else if ((opts->errors == EXFAT_ERRORS_RO) && !(sb->s_flags & MS_RDONLY)) {
                                                                  ^~~~~~~~~
                                                                  IS_RDONLY
  /build/source/exfat_core.c:1760:64: note: each undeclared identifier is reported only once for each function it appears in
  make[4]: *** [/nix/store/lfqxiwrk16kf2c2qz02wf6964hbzkgah-linux-5.0-rc1-dev/lib/modules/5.0.0-rc1/source/scripts/Makefile.build:277: /build/source/exfat_core.o] Error 1
  make[3]: *** [/nix/store/lfqxiwrk16kf2c2qz02wf6964hbzkgah-linux-5.0-rc1-dev/lib/modules/5.0.0-rc1/source/Makefile:1553: _module_/build/source] Error 2
  make[2]: *** [Makefile:152: sub-make] Error 2
  make[1]: *** [Makefile:15: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/lfqxiwrk16kf2c2qz02wf6964hbzkgah-linux-5.0-rc1-dev/lib/modules/5.0.0-rc1/build'
  make: *** [Makefile:35: all] Error 2
builder for '/nix/store/940nj3rrm79dwvpmmh9ds5bw86dccbmq-exfat-nofuse-2018-04-16-4.18.2018.10.12.drv' failed with exit code 2; last 10 log lines:
  /build/source/exfat_super.c:178:6: note: expected 'struct timespec *' but argument is of type 'struct timespec64 *'
   void exfat_time_unix2fat(struct exfat_sb_info *sbi, struct timespec *ts,
        ^~~~~~~~~~~~~~~~~~~
  cc1: some warnings being treated as errors
  make[4]: *** [/nix/store/vc1q3hvnv4mgwyvfpnb93br6x17svz81-linux-4.18.2018.10.12-dev/lib/modules/4.18.0/source/scripts/Makefile.build:318: /build/source/exfat_super.o] Error 1
  make[3]: *** [/nix/store/vc1q3hvnv4mgwyvfpnb93br6x17svz81-linux-4.18.2018.10.12-dev/lib/modules/4.18.0/source/Makefile:1500: _module_/build/source] Error 2
  make[2]: *** [Makefile:146: sub-make] Error 2
  make[1]: *** [Makefile:24: __sub-make] Error 2
  make[1]: Leaving directory '/nix/store/vc1q3hvnv4mgwyvfpnb93br6x17svz81-linux-4.18.2018.10.12-dev/lib/modules/4.18.0/build'
  make: *** [Makefile:35: all] Error 2
```
