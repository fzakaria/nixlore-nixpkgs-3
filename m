From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Sun, 01 Dec 2019 09:46:24 +0000
Message-ID: <73237.rc352332188@nixpkgs.nixlore.dev>
In-Reply-To: <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.patch.d07ba9b7be87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r352332188
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,180 @@ let
> [...]
> +      machine.succeed("stat -c '%a' /root | grep 700")
> 
>        # Did the swap device get activated?
>        # uncomment once https://bugs.freedesktop.org/show_bug.cgi?id=86930 is resolved
> -      $machine->waitForUnit("swap.target");
> -      $machine->succeed("cat /proc/swaps | grep -q /dev");
> +      machine.wait_for_unit("swap.target")
> +      machine.succeed("cat /proc/swaps | grep -q /dev")

many grep commands could be substituted by python asserts
