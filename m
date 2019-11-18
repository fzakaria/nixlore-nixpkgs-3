From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.plasma5: port to python
Date: Mon, 18 Nov 2019 17:28:43 +0000
Message-ID: <73134.rc347511358@nixpkgs.nixlore.dev>
In-Reply-To: <73134.rc344463196@nixpkgs.nixlore.dev>
References: <73134@nixpkgs.nixlore.dev> <73134.rc344463196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73134#discussion_r347511358
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
> @@ -32,34 +20,40 @@ import ./make-test.nix ({ pkgs, ...} :
> [...]
> -    # Check that logging in has given the user ownership of devices.
> -    $machine->succeed("getfacl -p /dev/snd/timer | grep -q alice");
> +    # Check that logging in has given the user ownership of devices
> +    machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
>  
> -    $machine->execute("su - alice -c 'DISPLAY=:0.0 dolphin &'");
> -    $machine->waitForWindow(" Dolphin");
> +    # Run Dolphin

ping ;-)
