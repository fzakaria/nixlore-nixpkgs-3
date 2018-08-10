From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysdig: 0.21.0 -> 0.22.1
Date: Fri, 10 Aug 2018 06:35:22 +0000
Message-ID: <44858.c411989546@nixpkgs.nixlore.dev>
In-Reply-To: <44858@nixpkgs.nixlore.dev>
References: <44858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44858#issuecomment-411989546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44858&attempt_id=ef9779dd-1dde-4eaa-b711-7c6186068526)

Attempted: sysdig

Partial log (click to expand)
```
                 from /build/source/userspace/libscap/scap_fds.c:19:
/nix/store/zxvpkal6ld7bhzivq9p332blxk64iwam-glibc-2.27-dev/include/bits/stdio2.h:64:10: note: '__builtin___snprintf_chk' output between 11 and 1102 bytes into a destination of size 1024
   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        __bos (__s), __fmt, __va_arg_pack ());
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:366: userspace/libscap/CMakeFiles/scap.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/syk3l6vxf2a0y373ibwbby2lkfp5r8cg-sysdig-0.22.1.drv' failed with exit code 2
error: build of '/nix/store/syk3l6vxf2a0y373ibwbby2lkfp5r8cg-sysdig-0.22.1.drv' failed
```
