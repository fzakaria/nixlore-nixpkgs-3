From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch install ISOs & netboot to overlayfs from unionfs-fuse
Date: Wed, 20 Dec 2017 14:44:37 +0000
Message-ID: <32897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32897
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc got it working with this for the AArch64 community box:

https://github.com/nix-community/aarch64-build-box/blob/7516c1b84fe861d0b01200ecf1f762051be08475/modules/netboot.nix#L33-L59

Presumably the hackiness could be lowered by doing a thing like we already do for unionfs-fuse:
https://github.com/NixOS/nixpkgs/blob/61da89bc8a5490c06642f6ff4b9a6ea61e5dc13b/nixos/modules/system/boot/stage-1-init.sh#L313

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32897
