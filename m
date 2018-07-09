From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sddm: use tmpfiles.d to wipe QML cache
Date: Mon, 09 Jul 2018 08:22:09 +0000
Message-ID: <43243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43243
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrades to plasma/sddm/qt would sometimes make sddm segfault and a fix was attempted in dae260034ca which does not seem to work.

I am not sure if the reason for the previously mentioned commit not working as intended is because the script that is run has insufficient privileges to actually delete the files or other files in the ```.cache``` directory needed to be blown away as well so now we run it using a ```tmpfiles.d``` fragment (which runs as root) and we remove everything under the ```.cache``` directory.

Cc: @ttuegel as author of the original change, @bkchr, @worldofpeace

Fixes #43241

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43243
base-commit: cac85f68122b1ffd77bc15c1b8eef9ec328693bf
