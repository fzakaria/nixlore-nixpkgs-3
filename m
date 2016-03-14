From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: add C++-specific paths if `-x cpp` is passed
Date: Mon, 14 Mar 2016 04:02:35 +0000
Message-ID: <13907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13907
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

I've encountered an issue with Emacs's company-mode failing to find standard C++ libraries, like `iostream`. Turned out it's so because company-mode calls `clang -x c++` (notice, not `clang++`). Our wrapper, on the other hand, adds necessary paths for C++ libraries only if binary ends with `++`. This seems like a valid use case (at least supported by both `clang` and `gcc`) -- in case of `clang` it can be used for auto-completion.

Notice that the issue is very minor, so I don't expect this to be pulled on its own (it's a mass rebuild, after all) -- only coupled with some other mass-rebuildy PR.

Tested by building `clang` itself (so wrapped `gcc` is tested by building `llvm`, `clang` and friends) and checking that the problem is gone.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13907
base-commit: d05a3cd763cedce9690ec21b2180425e8d70dabf
