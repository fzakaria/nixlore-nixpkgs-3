From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.examples.nix: fix documentation example
Date: Mon, 29 Oct 2018 14:21:56 +0000
Message-ID: <49255.rc228944929@nixpkgs.nixlore.dev>
In-Reply-To: <49255.patch.882587732f47@nixpkgs.nixlore.dev>
References: <49255@nixpkgs.nixlore.dev> <49255.patch.882587732f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49255#discussion_r228944929
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -105,7 +105,8 @@ rec {
>    };
> 
>    # 6. nix example to play with the container nix store
> -  # docker run -it --rm nix nix-store -qR $(nix-build '<nixpkgs>' -A nix)
> +  # docker load < $(nix-build '<nixpkgs>' -A dockerTools.examples.nix)
> +  # docker run -it --rm nix /bin/bash

This no longer checks the database is well initialized. In fact, to run this command, the `dockerTools.buildImage` function is sufficient.
