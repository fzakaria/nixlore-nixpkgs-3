From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Wed, 28 Apr 2021 18:44:51 +0000
Message-ID: <58121.c828693593@nixpkgs.nixlore.dev>
In-Reply-To: <58121@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#issuecomment-828693593
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If, just like with GRUB, we only test the "default fallback location" (`/EFI/BOOT/bootx64.efi`, `/EFI/BOOT/bootaa64.efi`) install, we should be good to go since it at least tests the generations file format.

Anyway, installing at the fallback location would be a requirement for some platforms, like U-Boot's UEFI on ARM. And also required on some bad UEFI implementations.
