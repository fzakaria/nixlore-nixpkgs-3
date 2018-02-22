From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] busybox: 1.28.0 -> 1.28.1
Date: Thu, 22 Feb 2018 20:55:48 +0000
Message-ID: <35363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35363
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor bump but one fix does impact our sandbox shell:
https://git.busybox.net/busybox/commit/?h=1_28_stable&id=59675c625d6500a9a0657481321954b0d1f63da9

You can try it with:
```console
$ nix run -f https://github.com/NixOS/nixpkgs/archive/master.tar.gz busybox-sandbox-shell -c busybox sh -c "shift 5 && echo eek"
eek
$
```
After this update:
```console
$ nix run -f .  busybox-sandbox-shell -c busybox sh -c "shift 5 && echo eek"
$ # no eek printed
```
bootstrap tools testing seems good.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35363
base-commit: 28e10850d638f75ed7004ed85a39d57f736cc1ac
