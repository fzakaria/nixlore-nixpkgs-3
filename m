From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 17:36:13 +0000
Message-ID: <72860.rc343231835@nixpkgs.nixlore.dev>
In-Reply-To: <72860.rc343230658@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.rc343230658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r343231835
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/udisks2.nix b/nixos/tests/udisks2.nix
> @@ -30,32 +30,41 @@ in
> [...]
>      ''
> -      my $stick = $machine->stateDir . "/usbstick.img";
> -      system("xz -d < ${stick} > $stick") == 0 or die;
> +      import lzma
> 
> -      $machine->succeed("udisksctl info -b /dev/vda >&2");
> -      $machine->fail("udisksctl info -b /dev/sda1");
> +      with lzma.open(

black fails on line length, as this becomes a nix store path so it demands I format it this way. We should probably make that more relaxed. Similarly I've had to format ` makeInstalledTest` testscript injection specifically with concatenating multi-line strings so it doesn't error out on it not being pretty.
