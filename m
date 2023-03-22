From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS install-grub.pl script doesn't handle GPT bios boot partition
Date: Wed, 22 Mar 2023 08:13:08 +0000
Message-ID: <24065.c1479080799@nixpkgs.nixlore.dev>
In-Reply-To: <24065@nixpkgs.nixlore.dev>
References: <24065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24065#issuecomment-1479080799
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GRUB does handle GPT-BIOS.  Currently [Root on ZFS guide](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html) uses a GPT disk with both legacy BIOS and EFI enabled.  You just need to set `boot.loader.grub.devices` correctly.
