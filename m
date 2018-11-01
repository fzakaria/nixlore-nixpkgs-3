From: "blinkingtwelve" <blinkingtwelve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot/initrd regression in remote (ssh) cryptsetup of root partition in 18.09 vs 18.03
Date: Thu, 01 Nov 2018 07:50:16 +0000
Message-ID: <49578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49578
X-GitHub-Login: blinkingtwelve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
LUKS-setupping the root partition in 18.09 differs from 18.03 in a way that makes remote (SSH) unlocking at boot time through initrd and then resuming the normal  boot sequence not possible. Or so it seems.

In 18.03, it was possible to SSH into the initrd environment, run `cryptsetup` "manually" to set up things appropriately, and then allow the boot to proceed by killing the *other* `cryptsetup` process that was blocking on user input on the TTY.

In 18.09, it seems that instead of having `cryptsetup` block on user input, we have the shell-internal `read` call reading from the TTY - see [source](https://github.com/NixOS/nixpkgs/blob/7697759/nixos/modules/system/boot/luksroot.nix#L134). As this is a shell-internal, the approach I took before (killing the TTY cryptsetup, causing the script to "move on") won't work anymore.

I'm not sure that was the blessed approach to begin with, but I'm even less sure of what the right approach should be now. I'd love to hear ;-)


### Steps to reproduce
1. Use:
```
boot.initrd.network.enable = true;  
boot.initrd.availableKernelModules = [ "yourNICmodule" ];
boot.initrd.network.ssh.enable = true;
boot.initrd.network.ssh.authorizedKeys = [ "yourauthorizedkeys" ];
boot.initrd.network.ssh.hostECDSAKey = "/etc/.dropbear_hostkey";
boot.initrd.luks.devices."test".device = "/dev/disk/by-uuid/some-uuid-of-some-LUKS-device";
```
2. Boot
3. SSH into the initrd
4. Cryptsetup the appropriate volumes
4. ???
5. Boot on

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.1023.06fb0253afa (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.1023.06fb0253afa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49578
