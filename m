From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading the latest bootable Azure image to stable requires stepping, results in broken image
Date: Wed, 29 May 2019 19:43:15 +0000
Message-ID: <62228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62228
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

1. The Azure images are old. One of them doesn't work. I believe the one that does work is the NixOps bootstrap image and lacks a channel out of the box. For the sake of this bug, I'm starting with this VHD: "https://nixos.blob.core.windows.net/images/nixos-image-16.09.1694.019dcc3-x86_64-linux.vhd"

2. You cannot upgrade from the latest to `19.03` or `nixos-unstable` directly. Instead I've found that I can do 16.09 -> 17.03 -> 18.03 -> 19.03 and everything works out. (I'll include the outputs from failed attempts when I try again. It did try to workaround not having the right version of Nix, but it basically kept failing on an evaluation in some specific gtk derivation deep down in.)

3. Except not really. If you upgrade to nixos-unstable and shut down the VM and try to start it, it will fail. It looks like the Grub entries are using FSUUID values and maybe the right kernel module isn't loaded for them to appear under those names? All I know is that the partuuid is there before shutdown, and then grub complains it can't find it on boot.

![screenshot-1559158913](https://user-images.githubusercontent.com/327028/58586088-28138900-820f-11e9-8fee-e7f9dac7c719.png)

I'll be repeating this again today, in an attempt to get something work stably.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62228
