From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Tue, 03 Dec 2019 23:39:06 +0000
Message-ID: <73237.rc353480807@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc352332085@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc352332085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r353480807
X-GitHub-Login: flokli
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

We can do a followup PR, this shouldn't be a reason to block this PR.
