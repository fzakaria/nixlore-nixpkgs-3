From: "plutotulp" <plutotulp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.pl fails during "nixos-rebuild boot" on 16.03
Date: Thu, 11 Aug 2016 20:37:57 +0000
Message-ID: <14831.c239284541@nixpkgs.nixlore.dev>
In-Reply-To: <14831@nixpkgs.nixlore.dev>
References: <14831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14831#issuecomment-239284541
X-GitHub-Login: plutotulp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit `/my/path/to/nixpkgs/nixos/modules/system/boot/loader/grub/install-grub.pl`. Locate the bit that uses `blkid` and provide the full path to the executable: `/run/current-system/sw/bin/blkid`. Seemed to work for me, but I then reverted back to 15.09 because I wanted to try to find out what the real problem is.
