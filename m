From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Upgraded MinGW-W64 to stable version 5.0.3
Date: Tue, 18 Apr 2017 06:58:32 +0000
Message-ID: <24985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24985
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is a new version of MinGW-W64, so I updated the package to use that.

I also refactored the package a bit and added the `--enable-idl` and `--enable-secure-api`
flags which I found necessary when hacking on MinGW cross compilation last October.

I tested all the packages in `crossMingwW64` and they all compile except for `coreutils`, `guile_1_8` (because `libsigsegv` fails), and `windows.wxMSW`. See #24984 for more details. Note that all three of those packages were broken before this change.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox][useSandbox] or `build-use-sandbox` in [`nix.conf`][nix.conf])
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all modified pkgs using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

[useSandbox]: http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox
[nix.conf]: http://nixos.org/nix/manual/#sec-conf-file

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24985
base-commit: dceb9ee3939c1ad3639d99b31fcd7fb9dd4b214d
