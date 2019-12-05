From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/gnome3: port to python
Date: Thu, 05 Dec 2019 08:30:36 +0000
Message-ID: <74943.rc354165411@nixpkgs.nixlore.dev>
In-Reply-To: <74943.patch.e089ff401d41@nixpkgs.nixlore.dev>
References: <74943@nixpkgs.nixlore.dev> <74943.patch.e089ff401d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74943#discussion_r354165411
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome3.nix b/nixos/tests/gnome3.nix
> @@ -38,27 +38,36 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
>  
>        # wait for alice to be logged in
> -      $machine->waitForUnit("default.target","alice");
> +      machine.wait_for_unit("default.target", "alice")
>  
>        # Check that logging in has given the user ownership of devices.
> -      $machine->succeed("getfacl -p /dev/snd/timer | grep -q alice");
> +      machine.succeed("getfacl -p /dev/snd/timer | grep -q alice")

how about `assert "alice" in machine.succeed("...")`
