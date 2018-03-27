From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu: Semi-frequent freezing on 4.15
Date: Tue, 27 Mar 2018 11:09:30 +0000
Message-ID: <37909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37909
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Everything will freeze but my mouse and sound for a second to ~30 seconds every now and then, and sometimes frequently.
I only really notice this when I'm downloading and I'm using something like firefox.
`dmesg | grep amdgpu`
`amdgpu 0000:2d:00.0: swiotlb buffer is full (sz: 2097152 bytes)`
`[ 5591.375008]  amdgpu_bo_do_create+0x184/0x3d0 [amdgpu]`
`[ 5591.375008]  ? amdgpu_fill_buffer+0x2e0/0x2e0 [amdgpu]`
`[ 5591.375008]  amdgpu_bo_create+0x3d/0x210 [amdgpu]`
`[ 5591.375008]  amdgpu_gem_object_create+0x6a/0xf0 [amdgpu]`
`[ 5591.375008]  ? amdgpu_gem_object_close+0x1b0/0x1b0 [amdgpu]`
`[ 5591.375008]  amdgpu_gem_create_ioctl+0x1c8/0x240 [amdgpu]`
`[ 5591.375008]  ? amdgpu_gem_object_close+0x1b0/0x1b0 [amdgpu]`
`[ 5591.375008]  ? amdgpu_gem_object_close+0x1b0/0x1b0 [amdgpu]`
`[ 5591.375008]  amdgpu_drm_ioctl+0x49/0x80 [amdgpu]`
This repeats a lot of times.

I'm using the linux_testing_bcachefs kernel, and it did this even before my recent pull request #37905
Probably has something to do with gpu acceleration on firefox interacting badly with the kernel driver, because I can do something like play a game and there's no issue. Perhaps a linux kernel patch is needed? I don't think the bcachefs kernel source pulls the latest kernel updates.

### Steps to reproduce
Have an AMD gpu that uses amdgpu driver with a 4.15 kernel and browse the web normally.
Possibly do this with a bcachefs kernel.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.09.git.4167600 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37909
