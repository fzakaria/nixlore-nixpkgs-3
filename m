From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: including syslimits.h fails if glibc is in build inputs
Date: Thu, 23 Jul 2015 08:54:45 +0000
Message-ID: <8962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8962
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure: http://hydra.nixos.org/build/23953373/nixlog/1/raw
```
In file included from /tmp/nix-build-virtualbox-5.0.0-3.18.19.drv-0/VirtualBox-5.0.0/src/VBox/ExtPacks/VBoxDTrace/include/VBoxDTraceLibCWrappers.h:33:0,
                 from /tmp/nix-build-virtualbox-5.0.0-3.18.19.drv-0/VirtualBox-5.0.0/src/VBox/ExtPacks/VBoxDTrace/onnv/cmd/dtrace/dtrace.c:71:
/nix/store/84ff6922izmz0g6akrpslibvabf7xf40-gcc-4.9.3/lib/gcc/i686-pc-linux-gnu/4.9.3/include-fixed/syslimits.h:7:25: error: no include path in which to search for limits.h
 #include_next <limits.h>
```
It seems to be a toolchain issue on i686 only for virtualbox:

a.c:
```
#include <limits.h>
#include <syslimits.h>

void main() {
}
```
Test: `gcc a.c`

OK x64: `nix-shell -A linuxPackages.virtualbox`

OK x86 stdenv: `nix-shell -A pkgsi686Linux.utillinux`

FAIL x86 for virtualbox: `nix-shell -A pkgsi686Linux.linuxPackages.virtualbox`

cc @vcunat @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8962
