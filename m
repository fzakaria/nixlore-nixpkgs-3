From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome3.gnome-control-center: Add mutter keybindings (backport to release-19.03)
Date: Thu, 18 Apr 2019 02:20:38 +0000
Message-ID: <59805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59805
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #19590 for release-19.03

(cherry picked from commit 1e6fec059dfd2728b6060479182f3c840bbfb661)

###### Motivation for this change

Backport of #59765

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS (through `nix-review`, see below)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using ~`nix-shell -p nix-review --run "nix-review wip"`~ `nix-shell -p nix-review --run "nix-review wip --branch release-19.03"`
- [x] Tested execution of ~all binary files (usually in `./result/bin/`)~ `results/gnome3.gnome-control-center/bin/gnome-control-center` (produced by the command above, in the nix-shell into which I was dropped by it)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59805
base-commit: 76c2fb25083f4381fe4ac10fb20c508db0277a52
