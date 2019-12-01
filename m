From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 10:07:52 +0000
Message-ID: <73237.rc352333421@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc352332085@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc352332085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352333421
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,180 @@ let
> [...]
> +      machine.succeed("nixos-install < /dev/null >&2")
> 
> -      $machine->succeed("umount /mnt/boot || true");
> -      $machine->succeed("umount /mnt");
> -      $machine->succeed("sync");
> +      machine.succeed("umount /mnt/boot || true")
> +      machine.succeed("umount /mnt")
> +      machine.succeed("sync")

yeah i thought so to. just wanted to do a straight port first without refactoring at the same time.
