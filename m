From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix{Flakes,Unstable}/update-1
Date: Fri, 30 Aug 2019 12:14:46 +0000
Message-ID: <67718.rc319484392@nixpkgs.nixlore.dev>
In-Reply-To: <67718.rc319483589@nixpkgs.nixlore.dev>
References: <67718@nixpkgs.nixlore.dev> <67718.rc319483589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67718#discussion_r319484392
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -195,12 +195,12 @@ in rec {
> [...]
> +    suffix = "pre20190829_ebc4dae";
>      src = fetchFromGitHub {
>        owner = "NixOS";
>        repo = "nix";
> -      rev = "aa82f8b2d2a2c42f0d713e8404b668cef1a4b108";
> -      hash = "sha256-MRY2CCjnTPSWIv0/aguZcg5U+DA+ODLKl9vjB/qXFpU=";
> +      rev = "ebc4dae51761cb54c1db28cf4d328d3f2f55b758";
> +      hash = "08rx6k15rrcjjdzmwzifvvsr6vpz0n5cccy9hv441fz5pvl7kyn9";

`hash` should be an SRI hash, which can be computed using `nix hash-file` or `nix to-sri`, e.g.
```
$ nix to-sri --type sha256 08rx6k15rrcjjdzmwzifvvsr6vpz0n5cccy9hv441fz5pvl7kyn9
sha256-yfp56L7lu0DIhskzxooF/26T9d4ufl5/k5LlXMI0PSM=
```
