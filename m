From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs master breaks nixops
Date: Thu, 25 Jan 2018 13:46:29 +0000
Message-ID: <34253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34253
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With nixops being:
/run/current-system/sw/bin/nixops: symbolic link to /nix/store/nm6iyrkjxyrz2br1cv8fiap9rwpj3cqy-nixops-1.5.1/bin/nixops

using the master branch of nixpkgs, the following failure output appears with deployment target `libvirtd`.

```
keepalive.> mounting Nix store...
keepalive.> mounting host's temporary directory...
keepalive.> starting stage 2 (/nix/store/9ksdkg15y6k620xzlch8w5vkjvvlj09m-vm-run-stage2)
keepalive.> Information: You may need to update /etc/fstab.
keepalive.>
Information: You may need to update /etc/fstab.
keepalive.>
mknod: /dev/vda1: File exists
keepalive.> [    1.087000] reboot: Power down
keepalive.> builder for ‘/nix/store/jssfngvvww49icqv9j8kvl4zwbwdxgc4-libvirtd-image.drv’ failed with exit code 1
keepalive.> cannot build derivation ‘/nix/store/qg65rxvyy6cn6hzssikdlq0lgwg5rd2w-libvirtd-ssh-image.drv’: 1 dependencies couldn't be built
keepalive.> error: build of ‘/nix/store/qg65rxvyy6cn6hzssikdlq0lgwg5rd2w-libvirtd-ssh-image.drv’ failed
```
When using a release branch (17.09) this problem does not exist.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34253
