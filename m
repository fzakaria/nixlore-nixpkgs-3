From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Sun, 15 Dec 2019 23:12:01 +0000
Message-ID: <75721.rc358013886@nixpkgs.nixlore.dev>
In-Reply-To: <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358013886
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -591,47 +591,55 @@ let
> [...]
> +                ipv4Table,
> +                targetIPv4Table,
> +            )
> +            assert (
> +                ipv6Table == targetIPv6Table
> +            ), """
> +              The IPv6 routing table does not match the expected one:
> +                Result:  %s

Nitpick:

```suggestion
                Result:   %s
```
