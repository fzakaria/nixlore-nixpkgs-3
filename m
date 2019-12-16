From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 20:33:44 +0000
Message-ID: <75721.rc358449782@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358079103@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358079103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358449782
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -102,35 +102,35 @@ let
> [...]
> +          router.wait_until_succeeds("ping -c 1 192.168.2.1")
> +          router.wait_until_succeeds("ping -c 1 192.168.2.2")
>  
>            # Test default gateway
> -          $router->waitUntilSucceeds("ping -c 1 192.168.3.1");
> -          $client->waitUntilSucceeds("ping -c 1 192.168.3.1");
> +          router.wait_until_succeeds("ping -c 1 192.168.3.1")
> +          client.wait_until_succeeds("ping -c 1 192.168.3.1")

https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358139172
