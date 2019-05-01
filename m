From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lua*Packages improvements
Date: Wed, 01 May 2019 09:39:02 +0000
Message-ID: <60614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60614
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I put everything inside a single PR, because there are multiple dependencies among the commits.  Feel free to review just parts.  I can split this later, in case some part is contentious.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] N/A Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of **some** pkgs that depend on this change ~~using `nix-shell -p nix-review --run "nix-review wip"`~~
- [ ] N/A Tested execution of all binary files (usually in `./result/bin/`)
- [ ] _Determined the impact on package closure size (by running `nix path-info -S` before and after)_
     Some packages newly have runtime dependency on lua interpreter or other lua packages it depends on, but that's probably not considered a regression.  Also, the luarocks builder additionally includes some docs, but that's not big.
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md), I think.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60614
base-commit: a381d42221b9fcd171fd892c75b6ea83eda36adb
