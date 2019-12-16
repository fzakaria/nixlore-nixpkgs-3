From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 10:40:42 +0000
Message-ID: <75721.rc358161969@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358080112@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358080112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358161969
X-GitHub-Login: tfc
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

Don't see it as a hard requirement. I am fine with either solutions, i just like code to be compact which also reduces the risk for unseen typos
