From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: add pg_query
Date: Fri, 08 Nov 2019 22:31:23 +0000
Message-ID: <72967.rc344392369@nixpkgs.nixlore.dev>
In-Reply-To: <72967.patch.b14a5c010174@nixpkgs.nixlore.dev>
References: <72967@nixpkgs.nixlore.dev> <72967.patch.b14a5c010174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72967#discussion_r344392369
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -416,6 +416,22 @@ in
>      ];
>    };
>  
> +  pg_query = attrs:
> +    let
> +      libpg_query = fetchurl {
> +        url = "https://codeload.github.com/lfittl/libpg_query/tar.gz/10-1.0.1";

This would pin the same version of libpg_query for all the released of the pg_query gem. Not sure what's the best option there...

Ideally we would know what version the gem wants to fetch and the ask the user to provide the right sha256 for that version.
