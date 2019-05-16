From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gtk-doc: build with meson, etc
Date: Thu, 16 May 2019 19:00:37 +0000
Message-ID: <61598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61598
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Mostly wanted to fix building documentation for `glib` and https://github.com/NixOS/nixpkgs/commit/6f892ad16490156247d9bdadceac8fd5ae874bae fixes what I [noticed](https://github.com/NixOS/nixpkgs/pull/61317#issuecomment-492899556) but it still fails.

See: https://gist.github.com/worldofpeace/7a54fc196ff6ecbe35b11ed2106422ec

Additionally 1.30 added the experimental `gtkdoc-mkhtml2` which needs `anytree` and `lxml`.
I haven't done anything to care for this because adding `anytree` to `gtk-doc` results in one of those
:curly_loop:

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61598
base-commit: 840e530934eb24f83788bb0933e304500ea0dc01
