From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Wed, 05 Aug 2020 09:53:54 +0000
Message-ID: <23926.c669099525@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-669099525
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a workaround?
I don't know which `.efi` files are belong to deleted generations, so even don't know what can be delete manually.

`nixos-rebuild boot` doesn't work on my machine with a full /boot partition.

UPDATE: My fault. It seems that I need to delete even more generations to get enough space.
After deleting enough system generations, backup `/boot/EFI/nixos/` somewhere else, clear up all the .efi files inside `/boot/EFI/nixos/`, and do `nix-rebuild boot`. It will generate the `.efi`'s for all the remaining entries, including the newly-built one.
