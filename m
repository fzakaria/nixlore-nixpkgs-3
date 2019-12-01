From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 10:23:05 +0000
Message-ID: <73237.rc352334349@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc352332371@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc352332371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352334349
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,180 @@ let
> [...]
> +      ${preBootCommands}
> 
> -        # We should find a file named /etc/gitconfig
> -        $machine->succeed("test -e /etc/gitconfig");
> +      machine.wait_for_unit("multi-user.target")
> +      # Booted configuration name should be Work
> +      machine.succeed("cat /run/booted-system/configuration-name >&2")
> +      machine.succeed("cat /run/booted-system/configuration-name | grep Work")

possibly
