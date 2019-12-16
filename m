From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 07:15:35 +0000
Message-ID: <75721.rc358079334@nixpkgs.nixlore.dev>
In-Reply-To: <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358079334
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -155,38 +155,38 @@ let
> [...]
> +              client.wait_until_succeeds("ping -c 1 192.168.2.2")
> +              client.wait_until_succeeds("ping -c 1 fd00:1234:5678:2::1")
> +              client.wait_until_succeeds("ping -c 1 fd00:1234:5678:2::2")
> +    
> +              router.wait_until_succeeds("ping -c 1 192.168.2.1")
> +              router.wait_until_succeeds("ping -c 1 192.168.2.2")
> +              router.wait_until_succeeds("ping -c 1 fd00:1234:5678:2::1")
> +              router.wait_until_succeeds("ping -c 1 fd00:1234:5678:2::2")

this code is rather repetitive and could live with some lists of ips, loops and well-named subprocedures, as in the example before
