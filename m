From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Tue, 17 Dec 2019 10:05:21 +0000
Message-ID: <75721.rc358700857@nixpkgs.nixlore.dev>
In-Reply-To: <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358700857
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -102,35 +103,35 @@ let
> [...]
> +              router.wait_until_succeeds("ping -c 1 192.168.1.2")
> +              router.wait_until_succeeds("ping -c 1 192.168.1.3")
> +              router.wait_until_succeeds("ping -c 1 192.168.1.10")
> +
> +          with subtest("Test vlan 2"):
> +              client.wait_until_succeeds("ping -c 1 192.168.2.1")
> +              client.wait_until_succeeds("ping -c 1 192.168.2.2")
> +

You forgot some whitespace here and there.
