From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use F2FS instead of ext4 in SD card images
Date: Tue, 23 Dec 2025 00:42:56 +0000
Message-ID: <42242.c3684657717@nixpkgs.nixlore.dev>
In-Reply-To: <42242@nixpkgs.nixlore.dev>
References: <42242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42242#issuecomment-3684657717
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I tried to update the PR, but there were too many conflicts

I copied the changes and took into account this comment https://github.com/NixOS/nixpkgs/pull/106031#discussion_r553808388

In the end, it is really small https://github.com/NixOS/nixpkgs/commit/5aa0604ee370c473f08a3bc13eca64039290f1f8 (on this branch https://github.com/pinage404/nixpkgs/tree/f2fs_sd_image)

I tried to build it
```sh
nix-build nixos \
  -I nixos-config=nixos/modules/installer/sd-card/sd-image-aarch64.nix \
  -A config.system.build.sdImage
nix-build nixos \
  --arg crossSystem '(import <nixpkgs> {}).lib.systems.examples.aarch64-multiplatform' \
  -I nixos-config=nixos/modules/installer/sd-card/sd-image-aarch64.nix \
  -A config.system.build.sdImage
nix-build nixos \
  --arg crossSystem '(import <nixpkgs> {}).lib.systems.examples.aarch64-multiplatform' \
  -I nixos-config=nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix \
  -A config.system.build.sdImage
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build nixos \
  --arg crossSystem '(import <nixpkgs> {}).lib.systems.examples.aarch64-multiplatform' \
  -I nixos-config=nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix \
  -A config.system.build.sdImage
```
I got a cross compilation issue with U-Boot

How to build it on `x86_64-linux` ?

---

I am only interested in the result of this, i am not interested in doing it, i haven't the knowledge to do these changes, i fiddle with things without understanding everything

If someone wants to go further, please do it =D
