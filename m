From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Thu, 05 Mar 2020 17:54:28 +0000
Message-ID: <81833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

appimage-run :
* doesn't patchelf the appimage packer (?) so not using it using appimageTools method would prevent issue.
* share same unpack/autopatchelf/... needs that appimageTools.
* separate shell script let me fix with linter ( for example fi missing ), add custom hooks etc.

[/home/genesis/tmp/''/home/genesis/.cache/appimage-run/37e15e46f3c5fb6958c22c752050f4effc096745afb3c4f6a97a5c98607bfbe6/squashfs-root/AppRun: line 101: 10002 Segmentation fault      (core dumped) pidof appimaged 2> /dev/null
](url)
avoiding AppRun in both would avoid such useless issue, as issue on packer. I'm working on it too.

one goal here is provide an improved appimage-run closer to appimageTools so the first really help to package with the second.

###### Things done

* unify both using a common shell script
* rewrite a clean? cmdline option parsing via getopts
* unify output of unpacking job
* simplify appimage-run that it could now be merge in appimageTools (some comment?)
* shellcheck checked!

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @tilpner
cc @timokau
cc @jtojnar
cc @volth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81833
base-commit: 84f862ed9142a773cd9491b68d56a956afe154be
