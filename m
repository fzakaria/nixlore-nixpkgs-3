From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.plasma5: port to python
Date: Mon, 25 Nov 2019 14:15:47 +0000
Message-ID: <73134.rc350207464@nixpkgs.nixlore.dev>
In-Reply-To: <73134.rc344463196@nixpkgs.nixlore.dev>
References: <73134@nixpkgs.nixlore.dev> <73134.rc344463196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73134#discussion_r350207464
X-GitHub-Login: worldofpeace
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

Ah, turns out that was a bug I noticed https://github.com/NixOS/nixpkgs/commit/ba03a1b731172c975ea9214f8370290d51677e42#commitcomment-36120265. Will switch to this now as it should be working properly.
