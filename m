From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: 0.7.0 -> 0.12.0
Date: Wed, 11 Sep 2019 10:50:03 +0000
Message-ID: <68438.rc323176305@nixpkgs.nixlore.dev>
In-Reply-To: <68438.rc323172369@nixpkgs.nixlore.dev>
References: <68438@nixpkgs.nixlore.dev> <68438.rc323172369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68438#discussion_r323176305
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -2,21 +2,27 @@
> [...]
> -    sha256 = "0qq2kp9h91rirlhml5vyzmi7rd4v3pkqjk2bn7mvdn578jnwww24";
> +    sha256 = "0blrbbnvnnxyw0idhglqdz16i7g6g86a6kw2iw707bg0yfdl1ncq";
>    };
>  
> +  patches = [
> +    # Version 0.12.0 does not build with go 1.13. See https://github.com/instrumenta/conftest/pull/85.
> +    # TODO: Remove once https://github.com/instrumenta/conftest/pull/85 is merged and lands in a release.
> +    ./go-1.13-deps.patch

Yes, initially it was the same, but @jpreese asked for more changes, including dependency update. IMO this is too much to add onto the `0.12.0` and can potentially change behavior - the proposed patch is the bare minimum to make the `0.12.0` version build on go 1.13
