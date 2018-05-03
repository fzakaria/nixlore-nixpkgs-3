From: "savorocks" <savorocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error while starting bluetooth service
Date: Thu, 03 May 2018 18:02:06 +0000
Message-ID: <39937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39937
X-GitHub-Login: savorocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I wanted to use my bluetooth keyboard (which I did use before) instead of a regular keyboard and i just included the following file in my config, that worked before:

```
{ config, pkgs, ... }:

{

  nixpkgs.config.packageOverrides =
  pkgs : {
    bluez = pkgs.bluez5;
  };

  services.xserver = {

    layout = "us";
    xkbVariant = "colemak";
    xkbOptions = "altwin:left_meta_win,ctrl:swap_rwin_rctl";
  };

  hardware.bluetooth.enable = true;

  systemd.services.bluetooth-device = {
    enable = true;
    description = "Bluetooth Power Up the Device";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = ''${pkgs.bluez}/bin/hciconfig hci0 up'';
    };
    wantedBy = ["multi-user.target"];
    requires = ["dbus-org.bluez.service"];
    after = ["dbus-org.bluez.service"];
  };

  systemd.services.apple-keyboard = {
    enable = true;
    description = "Bluetooth Connect Apple Keyboard";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = ''${pkgs.bluez}/bin/hcitool cc 04:DB:56:D2:37:0A'';
    };
    wantedBy = ["multi-user.target"];
    requires = ["bluetooth-device.service"];
    after = ["bluetooth-device.service"];
  };
}
```

Now this doesn't work, when I run: ```nixos-rebuild switch``` as sudo I get the following:

```
warning: the following units failed: bluetooth-device.service

● bluetooth-device.service - Bluetooth Power Up the Device
   Loaded: loaded (/nix/store/w4g04cgy89fcl8swvglv6y82aaj483d1-unit-bluetooth-device.service/bluetooth-device.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2018-05-03 19:40:56 CEST; 19ms ago
  Process: 5077 ExecStart=/nix/store/pqd75laa0x4ykplyda1ys7w3lk044mpn-bluez-5.49/bin/hciconfig hci0 up (code=exited, status=203/EXEC)
 Main PID: 5077 (code=exited, status=203/EXEC)

May 03 19:40:56 hp-desktop systemd[1]: Starting Bluetooth Power Up the Device...
May 03 19:40:56 hp-desktop systemd[5077]: bluetooth-device.service: Failed to execute command: No such file or directory
May 03 19:40:56 hp-desktop systemd[5077]: bluetooth-device.service: Failed at step EXEC spawning /nix/store/pqd75laa0x4ykplyda1ys7w3lk044mpn-bluez-5.49/bin/hciconfig: No such file or directory
May 03 19:40:56 hp-desktop systemd[1]: bluetooth-device.service: Main process exited, code=exited, status=203/EXEC
May 03 19:40:56 hp-desktop systemd[1]: bluetooth-device.service: Failed with result 'exit-code'.
May 03 19:40:56 hp-desktop systemd[1]: Failed to start Bluetooth Power Up the Device.
warning: error(s) occurred while switching to the new configuration
```

I can't really figure out what's the problem, and I also cannot find the solution online...
P.S. I connected the keyboard manually, but I want it to connect automatically after reboot.

### Steps to reproduce

1. Use the provided configuration (I stored it in a separate bluetooth.nix file and included a call to that file in my configuration)
2. run nixos-rebuild switch as sudo in terminal.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.09pre138871.af55a0c3002 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.09pre138871.af55a0c3002"`
 - channels(savo): `"nixos-17.09pre106916.c5badb123a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39937
