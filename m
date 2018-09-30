From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.pl fails during "nixos-rebuild boot" on 16.03
Date: Sun, 30 Sep 2018 13:26:16 +0000
Message-ID: <14831.c425720923@nixpkgs.nixlore.dev>
In-Reply-To: <14831@nixpkgs.nixlore.dev>
References: <14831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14831#issuecomment-425720923
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exact issue seems to pop up when trying to install i386-efi grub from x86_64 NixOS 18.03. Basically what I'm trying to do is set `nixpkgs.system = "x86_64-linux"` and `nixpkgs.config.packageOverrides = pkgs: rec {grub2 = (import <nixpkgs> {system = "i686-linux";}).grub2;};` on i686 nixos, and rebuilding with `nixos-rebuild boot --build-host root@64-bit-builder.lan`. Everything builds fine (on the remote host), then it all copies back to local store, and then this error pops up. What is the correct way to fix it ATM?
