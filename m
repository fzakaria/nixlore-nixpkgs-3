From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos hardware.steam-hardware.enable should add the uinput module to kernelModules
Date: Sat, 05 Oct 2019 15:24:23 +0000
Message-ID: <70471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70471
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I use a PlayStation 3 controller over bluetooth to control steam.  I recently updated to nixos-19.09.

In previous releases of nixos, I've had to add the following udev rule to be able to use my controller with _some_ steam games:

```nix
services.udev.extraRules = ''
  KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput", GROUP="input", MODE="0660"
'';
```

This rule changes `/dev/uinput` so it is read-write by people in the `input` group.  Some info about this is described in the following issue: https://github.com/NixOS/nixpkgs/pull/50901

With a recent version of Steam (which is in 19.09), this udev rule is apparently no longer needed: https://github.com/NixOS/nixpkgs/pull/66916

However, now that I have updated to 19.09, I've found that this still doesn't work for me.

The reason appears to be that until the `uinput` kernel module is loaded, the correct permissions are not applied to `/dev/uinput`.  I figured this out through the following comment:

https://github.com/chrippa/ds4drv/issues/93#issuecomment-265300511

My workaround has been to explicitly enable the `uinput` module:

```nix
boot.kernelModules = [ "uinput" ];
```

My suggestion is to add `uinput` to `boot.kernelModules` whenever `hardware.steam-hardware.enable` is enabled.

I will send a PR for this if it will be accepted.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.76, NixOS, 19.09beta606.3ba0d9f75cc (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(illabout): `""`
 - channels(root): `"nixos-19.09beta606.3ba0d9f75cc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam
# a list of nixos modules affected by the problem
module: hardware.steam-hardware.enable
```

cc @nyanloutre @mmahut  @vcunat @globin (who all have interacted on steam-releated PRs)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70471
