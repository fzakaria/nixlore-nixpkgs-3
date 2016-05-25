From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libpipeline fails to build on OSX
Date: Wed, 25 May 2016 13:11:13 +0000
Message-ID: <15694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15694
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

libpipeline fails to build on OSX with nixpkgs/master

```
make[2]: Entering directory '/private/var/folders/l7/bqwl4z8s45l_tk_406_bwjm40000gn/T/nix-build-libpipeline-1.4.1.drv-0/libpipeline-1.4.1/lib'
  CC       libpipeline_la-appendstr.lo
  CC       libpipeline_la-debug.lo
  CC       libpipeline_la-pipeline.lo
  CCLD     libpipeline.la
warning: /nix/store/avllgxhrpfg44i8sxmcxlc428fiw1cai-cctools-binutils-darwin/bin/nm: no name list
warning: /nix/store/avllgxhrpfg44i8sxmcxlc428fiw1cai-cctools-binutils-darwin/bin/nm: no name list
warning: /nix/store/avllgxhrpfg44i8sxmcxlc428fiw1cai-cctools-binutils-darwin/bin/nm: no name list
warning: /nix/store/avllgxhrpfg44i8sxmcxlc428fiw1cai-cctools-binutils-darwin/bin/nm: no name list
warning: /nix/store/avllgxhrpfg44i8sxmcxlc428fiw1cai-cctools-binutils-darwin/bin/nm: no name list
Undefined symbols for architecture x86_64:
  "_program_name", referenced from:
      _error in libgnu.a(error.o)
      _error_at_line in libgnu.a(error.o)
ld: symbol(s) not found for architecture x86_64
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:1175: recipe for target 'libpipeline.la' failed
make[2]: *** [libpipeline.la] Error 1
make[2]: Leaving directory '/private/var/folders/l7/bqwl4z8s45l_tk_406_bwjm40000gn/T/nix-build-libpipeline-1.4.1.drv-0/libpipeline-1.4.1/lib'
Makefile:1172: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/l7/bqwl4z8s45l_tk_406_bwjm40000gn/T/nix-build-libpipeline-1.4.1.drv-0/libpipeline-1.4.1'
Makefile:1104: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/rsnm4w0gdkwyw6y3xwzf77v5iiszqhl3-libpipeline-1.4.1.drv’ failed with exit code 2
error: build of ‘/nix/store/rsnm4w0gdkwyw6y3xwzf77v5iiszqhl3-libpipeline-1.4.1.drv’ failed
/Users/tpflug/.nix-profile/bin/nix-shell: failed to build all dependencies
```
### Steps to reproduce

$ nix-shell -p libpipeline
## Technical details
- System: OSX
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15694
