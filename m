From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecos: 2.0.6 -> 2.0.7
Date: Tue, 04 Feb 2020 04:33:32 +0000
Message-ID: <79187.rc374470145@nixpkgs.nixlore.dev>
In-Reply-To: <79187.patch.c39363689369@nixpkgs.nixlore.dev>
References: <79187@nixpkgs.nixlore.dev> <79187.patch.c39363689369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79187#discussion_r374470145
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/ecos/default.nix b/pkgs/development/libraries/science/math/ecos/default.nix
> @@ -29,9 +29,10 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "A lightweight conic solver for second-order cone programming";
> -    homepage = https://www.embotech.com/ECOS;
> +    homepage = "https://www.embotech.com/ECOS";
> +    downloadPage = "https://github.com/embotech/ecos";

I'll defer to someone like @jonringer, but is `downloadPage` an attribute we commonly put in `meta`?  Seems like it can be easily found from just looking at where `src` is downloading from.
