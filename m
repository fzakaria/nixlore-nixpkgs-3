From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /tmp tmpfs is using the systemd upstream mount.
Date: Sun, 17 Apr 2016 16:45:29 +0000
Message-ID: <14777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14777
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Because of how the tmp mount is defined (it is shipped with systemd), we are unable to configure the mounting of tmpfs without disabling boot.tmpOnTmpfs and providing a custom systemd.mounts. I've been able to do this here: 

https://gist.github.com/sheenobu/09947df2480e693161d3b3d83daddd49

Should the tmp.mount systemd unit be generated like above within the nixos config / https://github.com/NixOS/nixpkgs/blob/32b7b0009f168cb7e020d297c2f336ef352e9ec1/nixos/modules/system/boot/tmp.nix ?
### Steps to reproduce

Enable tmpOnTmpfs.
Check systemctl cat tmp.mount.
tmp.mount is labelled as shipped with systemd and therefore not something configurable within nixos.
tmp.mount has options listed but no way to change them.
## Technical details
- System: 16.03.581.e409886 
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version:  16.03.581.e409886

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14777
