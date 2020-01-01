From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libarchive on darwin on staging-next can't find lzma.h
Date: Wed, 01 Jan 2020 09:43:59 +0000
Message-ID: <76775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76775
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/109163870
https://github.com/NixOS/nixpkgs/pull/76705
```
  CC       libarchive/archive_read_support_filter_uu.lo
  CC       libarchive/archive_read_support_filter_xz.lo
libarchive/archive_read_support_filter_xz.c:45:10: fatal error: 'lzma.h' file not found
#include <lzma.h>
         ^~~~~~~~
1 error generated.
make[1]: *** [Makefile:6570: libarchive/archive_read_support_filter_xz.lo] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libarchive-3.4.0.drv-0/source'
make: *** [Makefile:3777: all] Error 2
builder for '/nix/store/1isxig6gy80hn2v6dgvjqw39hqrlcfl2-libarchive-3.4.0.drv' failed with exit code 2
```
cc @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76775
