From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qt5: Fallback to mktemp -d for temporary QT root.
Date: Sun, 13 Aug 2017 14:40:32 +0000
Message-ID: <28237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28237
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fallback to `mktemp -d` for temporary QT root, if invoked in shell mode.
Should fix problem from #27174.

###### Motivation for this change

Folks often complains on __qt5_nix__ dropped into source dir, when nix-shell -p qt5.qtbase invoked, so little hack was added,  to fallback to old solution with mktemp -d in shell mode.

Thing to be done -- figure out, why this dir not properly removed on shell exit.

PS Tested against master,  but PR to staging, to avoid unnessesary mass-rebuild.
(at least qastools and virtualbox builds with this patch applied).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28237
base-commit: 2d0f1c81649807e56e50a27c5632c833f4342842
