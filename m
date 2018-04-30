From: "iitalics" <iitalics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Properly put bspwm process in the background in module
Date: Mon, 30 Apr 2018 07:00:18 +0000
Message-ID: <39707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39707
X-GitHub-Login: iitalics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `bspwm` module doesn't start the process correctly. With the current behavior, you must kill both `bspwm` and `sxhkd` before the window manager fully quits.

###### Things done

Properly put the `bspwm` process in the background so that `waitPID` will be set correctly.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Additionaly, `bspwm` appears to have problems anyways when local config files are not present, but I haven't investigated this thoroughly enough.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39707
base-commit: d9684a2a0b1d5cbef26a9271c5d62f41ca2a49ca
