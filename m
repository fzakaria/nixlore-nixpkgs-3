From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Sat, 11 Aug 2018 12:50:18 +0000
Message-ID: <44896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR implements the first stage of the plan laid out by @flokli for managing the VirtualBox Oracle Extension Pack as a separate derivation:

https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-365070156

Currently, the VirtualBox Oracle Extension Pack needs to be downloaded directly by the end-user with the command `nix-prefetch-url`.  The `virtualbox` derivation takes a boolean `enableExtensionPack` flag that the user needs to set.

This PR makes the following changes/additions:

1.  Add the Virtualbox PUEL to the licenses file.  It has been added with `free = false`.  This means that only uses that have `config.allowUnfree = true` will be able to use it.
1.  Split the VirtualBox Oracle Extension Pack into a separate derivation.  It is now available in the `all-packages.nix` file as an attribute called `virtualboxExtpack`.
1.  Change the main `virtualbox` derivation so that instead of taking in a boolean flag called `enableExtensionPack`, it instead just takes a derivation it calls `extensionPack`.  When specified, this will normally just be the top-level `virtualboxExtpack`.
1.  Change the NixOS `virtualbox-host` module to enable the extension pack when `virtualisation.virtualbox.host.enableExtensionPack` is set to `true`.  This of course won't work unless `allowUnfree` is set to `true`.

Note that as explained in #34796, the end-user will still have to compile VirtualBox on their own machine.  However, they will NOT have to download the Oracle Extension Pack by hand.  I see this as an improvement.

This PR lays the ground-work for future improvements around VirtualBox and the Oracle Extension Pack.

Here is a NixOps file that can be used to test this change:
```nix
{
  network.description = "NixOS virtualbox test";

  # This is the configuration for a specific machine.  It follows the NixOS
  # configuration specification, which can be found below:
  # https://nixos.org/nixos/manual/index.html#ch-configuration
  vbox-test-server =
    { config, pkgs, ...}:
    {
      imports = [ ./vbox-test.nix ];

      deployment.targetEnv = "virtualbox";
      # deployment.virtualbox.headless = true;
      deployment.virtualbox.memorySize = 2024;
      deployment.virtualbox.vcpu = 1;
    };
}
```
And the corresponding `vbox-test.nix` file:
```nix
{ config, lib, pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;

  environment.systemPackages = with pkgs; [
    bash
    gitAndTools.gitFull
    firefoxWrapper
    xterm
  ];

  services.xserver.enable = true;
  services.xserver.layout = "us";
  services.xserver.desktopManager = {
    xfce.enable = true;
    default = "xfce";
  };
}
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44896
base-commit: 44a4370b1f3aa2b1b2416d8c09b8df6900f5c449
