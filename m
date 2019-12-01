From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 09:45:59 +0000
Message-ID: <73237.rc352332152@nixpkgs.nixlore.dev>
In-Reply-To: <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352332152
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,180 @@ let
> [...]
>          else
> -          ''$machine->succeed("test -e /boot/loader/loader.conf");''
> +          ''machine.succeed("test -e /boot/loader/loader.conf")''
>        }
> 
>        # Check whether /root has correct permissions.
> -      $machine->succeed("stat -c '%a' /root") =~ /700/ or die;
> +      machine.succeed("stat -c '%a' /root | grep 700")

why not `assert "700" in machine.succeed(...)`
