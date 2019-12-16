From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 07:24:41 +0000
Message-ID: <75721.rc358081614@nixpkgs.nixlore.dev>
In-Reply-To: <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358081614
X-GitHub-Login: tfc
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

Please don't use `%` formatting but rather `"x = {}".format(x)` or `f"x = {x}"`.

Python docs say:
https://docs.python.org/release/3.1.5/library/stdtypes.html#old-string-formatting-operations

> Note: The formatting operations described here are obsolete and may go away in future versions of Python. Use the new String Formatting in new code.
