From: "paulreimer" <paulreimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot Compile db (for pypy3) on macOS
Date: Thu, 17 Oct 2019 03:37:40 +0000
Message-ID: <71275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71275
X-GitHub-Login: paulreimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pypy3 cannot be installed using `home-manager` on macOS. The `db` package fails to build from source.

**To Reproduce**
Steps to reproduce the behavior:
1. Use latest macOS (Catalina 10.15, but same error on previous version)
2. Use latest `nixpkgs` (master)
3. Add `pkgs.pypy3` to home.packages (`pkgs.db` from binary cache does work/does not have this problem)
4. `home-manager switch`

**Expected behavior**
pypy3 package builds successfully (including all needed deps).

**Output/Errors**
Error encountered during `db-5.3.28` compilation:
```
<snip>
libtool: compile:  clang++ -c -I. -I../src -O ../lang/cxx/cxx_logc.cpp  -fno-common -DPIC -o .libs/cxx_logc.o
In file included from ../lang/cxx/cxx_db.cpp:13:
In file included from ./db_cxx.h:55:
In file included from /nix/store/zlfchqmml8d9yn1gi410jh95z8s9f19n-libc++-7.1.0/include/c++/v1/iostream:38:
In file included from /nix/store/zlfchqmml8d9yn1gi410jh95z8s9f19n-libc++-7.1.0/include/c++/v1/ios:216:
In file included from /nix/store/zlfchqmml8d9yn1gi410jh95z8s9f19n-libc++-7.1.0/include/c++/v1/__locale:15:
In file included from /nix/store/zlfchqmml8d9yn1gi410jh95z8s9f19n-libc++-7.1.0/include/c++/v1/string:500:
In file included from /nix/store/zlfchqmml8d9yn1gi410jh95z8s9f19n-libc++-7.1.0/include/c++/v1/string_view:176:
In file included from /nix/store/zlfchqmml8d9yn1gi410jh95z8s9f19n-libc++-7.1.0/include/c++/v1/__string:56:
In file included from /nix/store/zlfchqmml8d9yn1gi410jh95z8s9f19n-libc++-7.1.0/include/c++/v1/algorithm:644:
In file included from /nix/store/zlfchqmml8d9yn1gi410jh95z8s9f19n-libc++-7.1.0/include/c++/v1/memory:668:
/nix/store/zlfchqmml8d9yn1gi410jh95z8s9f19n-libc++-7.1.0/include/c++/v1/atomic:1098:27: error: too few arguments provided to function-like macro invocation
        {__base::store(__d); return __d;}
                          ^
./db.h:2785:9: note: macro 'store' defined here
#define store(a, b)     __db_dbm_store(a, b)
        ^
<snip, same error repeats multiple times>
```
**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.0.0, macOS 10.15`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(paulreimer): `"darwin, home-manager"`
 - channels(root): `"nixpkgs-20.03pre194957.bef773ed53f"`
 - nixpkgs: `/Users/paulreimer/Development/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71275
