From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia-x11: pass kernel.modDirVersion
Date: Sun, 24 Jun 2018 08:59:41 +0000
Message-ID: <42516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42516
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Don't figure modules directory in builder, pass it as variable from nix expression instead.

We need this for nvidia optimus script to work on non-NixOS:
https://nixos.wiki/wiki/nvidia#Nvidia_PRIME
https://github.com/dukzcry/crap/issues/3#issuecomment-399548689

We override nix packages in script so modules could be built against kernel on non-NixOS:
https://github.com/dukzcry/crap/blob/master/primerun/primerun.sh#L187

cast @crzyBrown (script user), @vcunat (nvidia package maintainer)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/42516
base-commit: 7bf378ce7fecf1c467bf2b49c47376306e795260
