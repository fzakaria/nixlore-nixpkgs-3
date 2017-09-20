From: "loskutov" <loskutov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang: wrong asan dlib reference on darwin
Date: Wed, 20 Sep 2017 19:53:54 +0000
Message-ID: <29611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29611
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to compile a file with ASan enabled on darwin, the resulting binary won't run.

### Steps to reproduce
```
[nix-shell:/tmp]$ clang++ -fsanitize=address hello.cpp
In file included from <built-in>:339:
<command line>:1:9: warning: '_FORTIFY_SOURCE' macro redefined [-Wmacro-redefined]
#define _FORTIFY_SOURCE 2
        ^
<built-in>:326:9: note: previous definition is here
#define _FORTIFY_SOURCE 0
        ^
1 warning generated.

[nix-shell:/tmp]$ otool -L a.out 
a.out:
	/nix/store/550dnbd6xwdgv3nss7vr8zk8mpvhcx7d-libc++-4.0.1/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
	/nix/store/7kbn9mkh51xr2d5psgxgric9jii49yph-llvm-4.0.1/lib/libclang_rt.asan_osx_dynamic.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/7ghdanyis355alwjrcrvlsfi7akc386q-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)

[nix-shell:/tmp]$ ./a.out
dyld: Library not loaded: /nix/store/7kbn9mkh51xr2d5psgxgric9jii49yph-llvm-4.0.1/lib/libclang_rt.asan_osx_dynamic.dylib
  Referenced from: /private/tmp/./a.out
  Reason: image not found
Abort trap: 6

[nix-shell:/tmp]$ find /nix/store/7kbn9mkh51xr2d5psgxgric9jii49yph-llvm-4.0.1/lib -name libclang_rt.asan_osx_dynamic.dylib
/nix/store/7kbn9mkh51xr2d5psgxgric9jii49yph-llvm-4.0.1/lib/clang/4.0.1/lib/darwin/libclang_rt.asan_osx_dynamic.dylib
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
macOS 10.12.6
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.14
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
18.03pre-git
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29611
