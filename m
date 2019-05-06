From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/systemd-boot: add support for memtest86 EFI app
Date: Mon, 06 May 2019 08:37:09 +0000
Message-ID: <61036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61036
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds support for installing the memtest86 EFI app and adding a boot entry for it with systemd-boot.

In order to test this, you can set the following in `/etc/nixos/configuration.nix`:
```nix
{ config, pkgs, ...}:

{
  boot.loader.systemd-boot.memtest86.enable = true;
}
```
This should work as long as you have `boot.loader.systemd-boot.enable` set to `true`.

You'll also need `allowUnfree` set to `true`, since memtest86 is not open source.

###### Motivation for this change

I wanted a way to install memtest86 easily from NixOS.  This is a follow-up of #60967.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61036
base-commit: 0a4cd28f84ed85eec38b0fc53f2b2079a13da2f2
