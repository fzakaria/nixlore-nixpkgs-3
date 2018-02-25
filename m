From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix service.kresd fails due to kresd-cachedir hiatus
Date: Sun, 25 Feb 2018 00:38:40 +0000
Message-ID: <35508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35508
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Without this change the kresd-cachedir enters an endless loop of restarts until systemd completely fails it after several retries. This in turn may cause kresd to be stopped by systemd, potentially leaving the system without a dns resolver.

Only relevant for 17.09, because master uses different services.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35508
base-commit: 84201ff131042b7293cb0c94525f2d6680bfd771
