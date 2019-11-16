From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS RPi4 after reloading new config would still keep things from the installer config
Date: Sat, 16 Nov 2019 08:28:02 +0000
Message-ID: <73487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73487
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description
Right now, the [sd-image-raspberrypi4.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix) imports [installation-device.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/installation-device.nix), which does multiple things, such as enabling the `nixos` user or disabling SSH and wpa_supplicant autostart.

According to https://github.com/NixOS/nixpkgs/issues/63576, the end-user should `nixos-generate-config` and `nixos-rebuild switch` to that new config. However, after a reboot, I saw both new config attributes (my created user was there) and old attributes (the nixos user was there, SSH was not autostarted, ...).

During the config switch, errors were spotted. However, later switches on the same config did not really do anything (seemingly like the last switch was successful).

Since `sd-image-raspberrypi.nix` also imports what `sd-image-raspberrypi4.nix` imports, it's likely that other Raspberry Pis would have the same issue.

## Reproducing
Steps to reproduce the behavior:
1. Create a NixOS image which imports `sd-image-raspberrypi4` [refer to "Creating an image"]
2. Flash the image to a micro SD card and plug it into the Raspberry Pi 4
3. Go to the Pi's tty/console
4. Generate a new `configuration.nix` and switch:
```sh
sudo nixos-generate-config
sudo nixos-rebuild switch
```
## Expected Behavior
There should've been no traces of the `installation-device.nix` file, meaning the `nixos` user shouldn't be there.

## Screenshots
![](https://media.discordapp.net/attachments/361910177961738244/645166397294510080/unknown.png)

## Metadata
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.75, NixOS, 20.03pre201329.f1682a7f126 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre201329.f1682a7f126"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Addendum: Creating an Image (has to be done on an aarch64 machine)

1. Save this file as `./sd-image.nix`
```nix
{ config, pkgs, lib, ... }:

{
	imports = [
		<nixpkgs/nixos/modules/installer/cd-dvd/sd-image-raspberrypi4.nix>
	];
}
```
2. Run this command
```sh
nix-build '<nixpkgs/nixos>' -A config.system.build.sdImage -I nixos-config=./sd-image.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73487
