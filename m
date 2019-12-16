From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 20:31:42 +0000
Message-ID: <75721.rc358448900@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358014241@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358014241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358448900
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -464,33 +464,27 @@ let
> [...]
> -          "Some virtual interface has not been properly cleaned:\n",
> -          "$residue\n"
> -        );
> +        machine.start()
> +        machine.wait_for_unit("network-online.target")
> +
> +        with subtest("Test interfaces set up"):
> +            assert targetList in machine.succeed("ip tuntap list | sort")

Yep, done
