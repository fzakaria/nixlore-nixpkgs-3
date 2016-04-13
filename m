From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fix CMake w. multiple outputs
Date: Wed, 13 Apr 2016 21:37:08 +0000
Message-ID: <14668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14668
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Previously we have not used several CMake variables for system header, library and program prefixes. Instead we set system prefix as glibc and filled several other variables. This breaks several CMake functions, for example `find_path`, when used to find glibc header. This:

```
PROJECT(TEST)
FIND_PATH(PTHREAD_INCLUDE_DIR pthread.h)
MESSAGE(STATUS "TEST: ${PTHREAD_INCLUDE_DIR}")
```

Would not work without this patch. This also breaks `avidemux` now.

Also this updates CMake 2.8 to actually be compatible with multiple outputs, and cleanups patch a bit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14668
base-commit: ae7b54d0b483fb68de86571bc0ccf9d60135d944
