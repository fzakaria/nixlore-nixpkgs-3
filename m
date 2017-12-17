From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slurm-spank-x11: init at 0.2.5
Date: Sun, 17 Dec 2017 20:44:22 +0000
Message-ID: <32774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32774
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
srun allows to run interactive session on compute nodes. The slurm-spank-x11 plugin adds the
possibility to also forward X11, which is not possible in the standard setup. This addon
is the recommended method of integrating X11 from the slurm website (https://slurm.schedmd.com/faq.html#x11). This commit adds the plugin as  a new package
and integrates it into NixOS via a new option (enableSrunX11) in the slurm module.

CC @jagajaga
###### Things done

Tested in a virtualbox setup with minimal configuration.nix.
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
slurm test still succeeds.
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32774
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
