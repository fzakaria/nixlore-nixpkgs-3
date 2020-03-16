From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mate desktop manager crashes with xmonad
Date: Mon, 16 Mar 2020 10:31:02 +0000
Message-ID: <82719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82719
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using mate desktop manager with xmonad, export commands in the mate desktop manager seems to not get exported because they get sandwiched between xmonad command and mate command.
The issue would happen even if #81873 gets fixed.
It seems that some desktop managers don't use export but mate is using export.

`mate.nix`
https://github.com/NixOS/nixpkgs/blob/a2e06fc3423c4be53181b15c28dfbe0bcf67dd73/nixos/modules/services/x11/desktop-managers/mate.nix#L50-L74

`plasma5.nix`
https://github.com/NixOS/nixpkgs/blob/641e1029748a8ccd5fc052f0029e2fee89ebd0ef/nixos/modules/services/x11/desktop-managers/plasma5.nix#L89-L104

I have no idea how `start` in `mate.nix` should be changed to make export commands work without fixing the below part where window manager and desktop manager gets concanated.

https://github.com/NixOS/nixpkgs/blob/e7f2ad0db9d9fc281539e8104f1799fd7eb7a511/nixos/modules/services/x11/display-managers/default.nix#L385-L400

I made temporary fix by spliting `start` into `export` variable and  `start` variable but then you have to change the above part and introduce new 'export' variable. I'm not sure it's ok to do this!

**To Reproduce**
Steps to reproduce the behavior:
1. make below code as `temporary-override.nix` in the same directory as `configuration.nix`. This code solves #81873.
```
{ config, pkgs, ... }:

with pkgs.lib;

let
  inherit (pkgs.lib) mkOption mkIf optionals literalExample mkForce;
  cfgwM = config.services.xserver.windowManager.xmonad;
  xmonad = pkgs.xmonad-with-packages.override {
    ghcWithPackages = cfgwM.haskellPackages.ghcWithPackages;
    packages = self: cfgwM.extraPackages self ++
                     optionals cfgwM.enableContribAndExtras
                     [ self.xmonad-contrib self.xmonad-extras ];
  };
  xmonadBin = pkgs.writers.writeHaskell "xmonad" {
   ghc = cfgwM.haskellPackages.ghc;
    libraries = [ cfgwM.haskellPackages.xmonad ] ++
                cfgwM.extraPackages cfgwM.haskellPackages ++
                optionals cfgwM.enableContribAndExtras
                (with cfgwM.haskellPackages; [ xmonad-contrib xmonad-extras ]);
  } cfgwM.config;
  in
  { 
    services.xserver = {
      windowManager.session = mkForce [{
        name = "xmonad";
        start = if (cfgwM.config != null) then ''
          ${xmonadBin} &  # this fix #81873.
          waitPID = $!
        '' else ''
        systemd-cat -t xmonad ${xmonad}/bin/xmonad &
          waitPID = $!
        '';
      }];
    };
  }
```
2. add below code in `configuration.nix` and `nixos-rebuild boot`
```
...
 imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./temporary-override.nix
    ];
  services = {
    xserver = {
      enable = true;
      displayManager.defaultSession = "mate+xmonad";
      desktopManager = {
        mate.enable = true;
      };
      windowManager.xmonad = {
        enable = true;
        enableContribAndExtras = true;
        config = (xmonad_config);
        extraPackages = haskellPackages: [
          haskellPackages.xmonad-contrib
          haskellPackages.xmonad-extras
          haskellPackages.xmonad
        ];
      };
    };
  };
...
```
3. result of `/nix/store/<hash>-xsession` file
```
#! /nix/store/9gy2bmpz3qawxr3g8hqhfgkf32wb0wfl-bash-4.4-p23/bin/bash

# Legacy session script used to construct .desktop files from
# `services.xserver.displayManager.session` entries. Called from
# `sessionWrapper`.

# Start the window manager.
/nix/store/9ip4vkrx93ch30vlwwjhw71m9fcpp1j8-xmonad &
waitPID = $!

# Start the desktop manager.
export XDG_MENU_PREFIX="mate-"

# Let caja find extensions
export CAJA_EXTENSION_DIRS="$CAJA_EXTENSION_DIRS${CAJA_EXTENSION_DIRS:+:}/nix/store/bbcicbb2vi60bxbv42f1pb3hd8s271z9-system-path/lib/caja/extensions-2.0"
..................................................................................
............................. lots of exports .............................
..................................................................................
if [ -d "/nix/store/mkl9wa9i6g0g59jhfksyh4iqvrr8i69a-mate-control-center-1.24.0/lib/girepository-1.0" ]; then
  export GI_TYPELIB_PATH=$GI_TYPELIB_PATH${GI_TYPELIB_PATH:+:}/nix/store/mkl9wa9i6g0g59jhfksyh4iqvrr8i69a-mate-control-center-1.24.0/lib/girepository-1.0
  export LD_LIBRARY_PATH=$LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}/nix/store/mkl9wa9i6g0g59jhfksyh4iqvrr8i69a-mate-control-center-1.24.0/lib
fi

/nix/store/xjrdhmnd3935v90imicny1qlyp1gmp9v-mate-session-manager-1.24.0/bin/mate-session  &
waitPID=$!

test -n "$waitPID" && wait "$waitPID"

/nix/store/1832pwynjjy096w5fy3hk21j7873ldy8-systemd-243.7/bin/systemctl --user stop graphical-session.target

exit 0
```
**Expected behavior**
Global Variables be exported so that various mate-related utilities such as caja-extension gets enabled. But if you try
`echo $CAJA_EXTENSION_DIRS` in terminal, nothing echoes.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.23, NixOS, 20.09pre215947.82b54d49066 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `""`
 - channels(sepiabrown): `""`
 - nixpkgs: `/nix/store/w8s6mcva9z073fqf6v1jmj6dhjjl0w5f-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module:  nixpkgs/nixos/modules/services/x11/desktop-managers/mate.nix 
         nixpkgs/nixos/modules/services/x11/display-managers/default.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82719
