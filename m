From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 09:42:43 +0000
Message-ID: <73237.rc352331946@nixpkgs.nixlore.dev>
In-Reply-To: <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352331946
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,180 @@ let
> [...]
>        # Make sure that we get a login prompt etc.
> -      $machine->succeed("echo hello");
> -      #$machine->waitForUnit('getty@tty2');
> -      #$machine->waitForUnit("rogue");
> -      $machine->waitForUnit("nixos-manual");
> +      machine.succeed("echo hello")
> +      # machine.wait_for_unit("getty@tty2")
> +      # machine.wait_for_unit("rogue")

it looks like "echo hello" is a leftover from earlier experiments. is this and the commented out lines going to vanish before this is merged?
