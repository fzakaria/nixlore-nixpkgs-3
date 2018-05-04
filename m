From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figure out and clean up fsck and auto-resizing options
Date: Fri, 04 May 2018 04:08:00 +0000
Message-ID: <39934.c386501209@nixpkgs.nixlore.dev>
In-Reply-To: <39934@nixpkgs.nixlore.dev>
References: <39934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39934#issuecomment-386501209
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for completeness, there is a third implementation in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/sd-image.nix#L130 which should probably be switched to use one of the other two.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/grow-partition.nix should learn a thing or two from the sd-image.nix implementation though, as in not determining the root device by string processing. I don't see a way to get the partition number from `lsblk` (sd-image.nix just hardcodes the partition number 2). Maybe it can be queried from `udev`.
