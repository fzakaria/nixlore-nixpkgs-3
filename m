From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] typora: don't set XDG_RUNTIME_DIR
Date: Tue, 26 Jun 2018 01:19:21 +0000
Message-ID: <42597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42597
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I introduced
https://github.com/NixOS/nixpkgs/blob/daf3220213163c1e45f56abb14f245f9e5e213b4/pkgs/applications/editors/typora/default.nix#L84
in #41125 to fix the infamous gsettings error.

I discovered that this is not needed, and will make a `XDG_RUNTIME_DIR` in the current directory that it was executed in. I don't think this needs to be wrapped either.

Other than that this pr includes a version bump to 0.9.53.
[Release Notes](https://typora.io/windows/dev_release.html)
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42597
base-commit: b385d0469777f77907d365b61c0ef4a51769136e
