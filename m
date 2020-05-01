From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/virtualbox-guest: support VMSVGA graphics adapter
Date: Fri, 01 May 2020 14:04:38 +0000
Message-ID: <86473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86473
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes VMSVGA the default and recommended graphics adapter for virtualbox.

###### Motivation for this change

Currently with virtualbox 6.1.6 [guest resizing is broken](https://www.virtualbox.org/ticket/19496).

Also Virtualbox complains that `VBoxVGA` is not the recommended graphics adaptere for linux guests, and that `VMSVGA` should be used. In newer versions of Virtualbox (6.1+) `VMSVGA` seems to be the only adapter supporting 3D acceleration (https://github.com/NixOS/nixpkgs/issues/81850).

This PR makes `VMSVGA` work out of the box in NixOS, including Auto resize and 3D acceleration.

###### Things done

I tested the resulting machine with:
-  `VMSVGA` with 3D (OK)
- `VMSVGA` without 3D (OK)
- `VBoxVGA` (OK, [no auto resize](https://www.virtualbox.org/ticket/19496))

`VBoxVGA` is still supported, but I could not test autoresizing as it is currently broken, even before my changes.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86473
base-commit: fb02974b97768ec4b553a5c9b8bec7f5e00e7499
