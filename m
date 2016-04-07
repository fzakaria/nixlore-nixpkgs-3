From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg.libX11 does not compile on darwin
Date: Thu, 07 Apr 2016 08:14:10 +0000
Message-ID: <14510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14510
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

xorg.libX11 fails to compile with clang; giving the following error on configure:

> configure: error: /nix/store/i4x242i46c7ldq1fy8vzc55f0k4q5wn3-clang-wrapper-3.7.1/bin/cpp does not preserve whitespace with or without -traditional.  I don't know what to do.

As far as I can see, this was a common issue in 2012. 

https://lists.freebsd.org/pipermail/freebsd-x11/2012-December/012652.html
https://lists.freebsd.org/pipermail/freebsd-ports/2012-July/077128.html
### Steps to reproduce

```
nixpkgs $ git rev-parse HEAD
15434be579bb5257944b9e632422e73cfffa7551
nixpkgs $ nix-build -A xorg.libX11 --no-out-link
these derivations will be built:
  /nix/store/8zaslsyc06fff48q77jjaikk8mjnvmzs-libX11-1.6.3.drv
building path(s) ‘/nix/store/vp0kaax25qw6cv5p5k2rb07nys9g7k3s-libX11-1.6.3-man’, ‘/nix/store/z0zyz6zygz2bpcrad6gabymkg3y2pg3d-libX11-1.6.3’
unpacking sources
unpacking source archive /nix/store/pv08ykxxwz6p0y8h63g376lyk2w168zm-libX11-1.6.3.tar.bz2
source root is libX11-1.6.3
setting SOURCE_DATE_EPOCH to timestamp 1425940726 of file libX11-1.6.3/INSTALL
patching sources
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/z0zyz6zygz2bpcrad6gabymkg3y2pg3d-libX11-1.6.3
checking build system type... x86_64-apple-darwin15.4.0
checking host system type... x86_64-apple-darwin15.4.0
checking for gcc... clang
checking whether the C compiler works... yes
...
configure: error: /nix/store/i4x242i46c7ldq1fy8vzc55f0k4q5wn3-clang-wrapper-3.7.1/bin/cpp does not preserve whitespace with or without -traditional.  I don't know what to do.
builder for ‘/nix/store/8zaslsyc06fff48q77jjaikk8mjnvmzs-libX11-1.6.3.drv’ failed with exit code 1
error: build of ‘/nix/store/8zaslsyc06fff48q77jjaikk8mjnvmzs-libX11-1.6.3.drv’ failed
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

```
$ uname -a
Darwin Utkus-MacBook-Pro.local 15.4.0 Darwin Kernel Version 15.4.0: Fri Feb 26 22:08:05 PST 2016; root:xnu-3248.40.184~3/RELEASE_X86_64 x86_64
```
- Nix version: (run `nix-env --version`)

```
$ nix-env --version
nix-env (Nix) 1.10
```
- Nixpkgs version: 

```
nixpkgs $ git rev-parse HEAD
15434be579bb5257944b9e632422e73cfffa7551
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14510
