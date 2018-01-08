From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: superfluous dependency on zfs-util of grub
Date: Mon, 08 Jan 2018 19:54:01 +0000
Message-ID: <33628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33628
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment grub2 has unconditional dependency on zfs. See file pkgs/tools/misc/grub/2.0x.nix:
```
 , zfsSupport ? true
```

I believe this is wrong, because there is a configuration option:

boot.loader.grub.zfsSupport
Whether GRUB should be built against libzfs. ZFS support is only available for GRUB v2. This option is ignored for GRUB v1.
Type: boolean
Default: false

Even when the option is false, grub depends on zfs-util.

I believe grub configuration should respect configuration option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33628
