From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 09:54:22 +0000
Message-ID: <75721.rc358139172@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358080112@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358080112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358139172
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -294,25 +294,25 @@ let
> [...]
> +    
> +              client2.wait_until_succeeds("ping -c 1 192.168.1.1")
> +              client2.wait_until_succeeds("ping -c 1 192.168.1.2")
> +              client2.wait_until_succeeds("ping -c 1 192.168.1.3")
> +    
> +              router.wait_until_succeeds("ping -c 1 192.168.1.1")
> +              router.wait_until_succeeds("ping -c 1 192.168.1.2")
> +              router.wait_until_succeeds("ping -c 1 192.168.1.3")

In general I prefer simple, repetetive code in tests as opposed to more complex solutions.
At the moment you can read the test without knowing much about how python works.
Your example makes the code more compact / elegant, but also harder to understand.
I can refactor it if you want, but I don't think we should strive for idiomatic python in these tests.
