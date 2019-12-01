From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 09:45:02 +0000
Message-ID: <73237.rc352332085@nixpkgs.nixlore.dev>
In-Reply-To: <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352332085
X-GitHub-Login: tfc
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

all these groups of steps would be perfect candidates for descriptive `with subtest(....):` sections.
