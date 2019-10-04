From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc doesn't cross-compile to AArch64 on 19.09
Date: Fri, 04 Oct 2019 15:07:57 +0000
Message-ID: <70406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70406
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently attempting to cross-compile `glibc` on the 19.09 branch (10e61bf5be57736035ec7a804cb0bf3d083bf2cf) fails due to warnings.

**To Reproduce**
Steps to reproduce the behavior:
```
$ git clone git@github.com:nixos/nixpkgs
$ git -C nixpkgs checkout 19.09-beta
$ cat >test.nix <<EOF
let
  nixpkgs = import ./nixpkgs {
    crossSystem = (import ./nixpkgs/lib).systems.examples.aarch64-multiplatform;
  };
in nixpkgs.glibc
EOF
$ nix build -f test.nix
```
This fails with:
```
nss_nisplus/nisplus-parser.c: In function '_nss_nisplus_parse_pwent':
nss_nisplus/nisplus-parser.c:90:7: error: 'strncpy' destination unchanged after copying no bytes [-Werror=stringop-truncation]
       strncpy (first_unused, numstr, len);
       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
nss_nisplus/nisplus-parser.c:106:7: error: 'strncpy' destination unchanged after copying no bytes [-Werror=stringop-truncation]
       strncpy (first_unused, numstr, len);
       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
make[2]: *** [../o-iterator.mk:9: /build/build/nis/nisplus-parser.os] Error 1
make[2]: Leaving directory '/build/glibc-2.27/nis'
make[1]: *** [Makefile:215: nis/others] Error 2
make[1]: Leaving directory '/build/glibc-2.27'
make: *** [Makefile:9: all] Error 2
builder for '/nix/store/209s6slyg85z1a7mig0xw4qdbbkf9jr7-glibc-2.27-aarch64-unknown-linux-gnu.drv' failed with exit code 2
```
**Expected behavior**

`glibc` builds successfully.

**Additional context**

This appears to be a bug in glibc 2.27 which is fixed by https://sourceware.org/git/?p=glibc.git;a=commit;h=780684eb04298977bc411ebca1eadeeba4877833. Perhaps this patch should be added to the nix derivation?

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- glibc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70406
