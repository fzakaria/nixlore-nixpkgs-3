From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 20:30:53 +0000
Message-ID: <75721.rc358448528@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358081614@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358081614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358448528
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -591,47 +591,55 @@ let
> [...]
> +        with subtest("test routing tables"):
> +            ipv4Table = machine.succeed("ip -4 route list dev eth0 | head -n3").strip()
> +            ipv6Table = machine.succeed("ip -6 route list dev eth0 | head -n3").strip()
> +            assert (
> +                ipv4Table == targetIPv4Table
> +            ), """
> +              The IPv4 routing table does not match the expected one:
> +                Result:  %s

Fixed
