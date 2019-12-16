From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 20:32:41 +0000
Message-ID: <75721.rc358449326@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358079334@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358079334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358449326
X-GitHub-Login: kampka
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

I'll stick to https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358139172 :)
