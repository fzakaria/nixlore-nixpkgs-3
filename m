From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xdg-desktop-portal-wlr: init at 0.1.0
Date: Fri, 27 Mar 2020 11:28:48 +0000
Message-ID: <83485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83485
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In this tiring times, more and more people are using conference calls, some of them being in Sway (me included). It was a sad day when I realised a had to change environments to share my screen. This is an attempt to solve the issue.

By enabling the `pipewire` service, enabling `xdg.portal`, and adding this package to the `xdg.portal.extraPortals`, some applications (including Firefox if `gtkUsePortal` is true), should be able to copy the screen.

Notes:
- This package depends on Pipewire 0.3+, hence why I was branching from/to the staging branch (see pull #81626)
- This package depends on wlroots 0.9.0+, also not currently on NixOS 19.09 (#76787)

I didn't want to rebuild my PC config using the staging branch so I tried to build a VM using the following minimal config, but Firefox was so slow I couldn't test anything :-/
```nix
{ config, pkgs, ... }:

{
  fileSystems."/".label = "vmdisk";
  networking.hostName = "vmHost";

  users.extraUsers.vm = {
    password = "vm";
    shell = "${pkgs.bash}/bin/bash";
    group = "wheel";
    packages = with pkgs; [ firefox-wayland ];
    isNormalUser = true;
  };
  security.sudo = {
    enable = true;
    wheelNeedsPassword = false;
  };

  programs.sway.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-wlr ];
    gtkUsePortal = true;
  };

  services.pipewire.enable = true;

  documentation = {
    enable = false;
    nixos.enable = false;
  };
}
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83485
base-commit: 39d2c57b7d0853afa5eaa916b34789769f4312a8
