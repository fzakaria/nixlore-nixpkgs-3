From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 09:44:29 +0000
Message-ID: <73237.rc352332064@nixpkgs.nixlore.dev>
In-Reply-To: <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352332064
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,180 @@ let
> [...]
> -      $machine->succeed("cat /mnt/etc/nixos/hardware-configuration.nix >&2");
> +      machine.succeed("cat /mnt/etc/nixos/hardware-configuration.nix >&2")
>  
> -      $machine->copyFileFromHost(
> +      machine.copy_file_from_host(
>            "${ makeConfig { inherit bootLoader grubVersion grubDevice grubIdentifier grubUseEfi extraConfig; } }",
> -          "/mnt/etc/nixos/configuration.nix");
> +          "/mnt/etc/nixos/configuration.nix",

wouldn't this path be visible in the VM anyway as it's from the nix store path? wouldn't then `machine.succeed("cp ${makeConfig ...} /mnt/etc/nixos/configuration.nix")` work or is this suggestion stupid becasue i am missing out anything really fundamental?
