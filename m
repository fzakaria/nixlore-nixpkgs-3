From: "Ayplow" <Ayplow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluez-alsa unusable without alsa experience
Date: Wed, 02 Oct 2019 13:52:49 +0000
Message-ID: <70254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70254
X-GitHub-Login: Ayplow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempting to use the bluez-alsa package (introduced in https://github.com/NixOS/nixpkgs/pull/47236), I dont really have any idea where to start on configuration. 

The 'default' service that [bluez-alsa's README](https://github.com/Arkq/bluez-alsa#configuration--usage) says is added on installation doesnt seem to start -
I'd appreciate some pointers on how best to add this as a (module?) to nixpkgs.
```
$ sudo ps -aux  | grep blue
root       848  0.0  0.0   8180  4760 ?        Ss   14:19   0:00 /nix/store/956ck98nhxg6km8cga41lnd6jg4h4jiz-bluez-5.50/libexec/bluetooth/bluetoothd
user     2245  0.0  0.0 129000  2360 pts/2    S+   14:44   0:00 grep blue
```

@oxij Could you share what configuration changes you made to enable it? 

### Steps to reproduce

```nix
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

let
  username = "...";
  hostName = "...";
  timeZone = "...";
in
{
  imports = [ ./hardware-configuration.nix ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = null;

  networking.hostName = hostName;
  networking.wireless.enable = true;

  i18n.consoleUseXkbConfig = true;

  fonts.fonts = [ pkgs.roboto ];

  time.timeZone = timeZone;

  environment.systemPackages = with pkgs; [
    alacritty bluez-alsa
  ];

  # Enable sound.
  sound.enable = true;
  
  hardware.bluetooth = {
    enable = true;
    extraConfig = "
[General]
Enable=Media,Socket
ControllerMode = bredr
    ";
    powerOnBoot = true;
  };

  services = {
    tlp.enable = true;
    xserver = {
      enable = true;
      layout = "gb";
      libinput.enable = true;
      desktopManager.xfce.enable = true;
      displayManager.auto = {
          enable = true;
          user = username;
      };
    };
  };
  
  users.users.user = {
    name = username;
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  system.stateVersion = "19.09";
}
```

## Technical details

Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.75, NixOS, 19.09beta554.6bce1acd26f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09beta554.6bce1acd26f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70254
