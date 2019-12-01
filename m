From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 10:07:11 +0000
Message-ID: <73237.rc352333385@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc352332064@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc352332064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352333385
X-GitHub-Login: betaboon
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

i dont think it is available in the VMs nix-store.
