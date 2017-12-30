From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 30 Dec 2017 04:09:40 +0000
Message-ID: <26805.rc159116462@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.7f3ca3e21a22@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.7f3ca3e21a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159116462
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -14,11 +14,22 @@ rec {
>    mkDerivation =
>      { name ? ""
>  
> -    , nativeBuildInputs ? []
> -    , buildInputs ? []
> +    # TODO(@Ericson2314): Stop using legacy dep attribute names
> +    #                              host offset -> target offset
> +    , depsBuildBuild              ? []    # -1 -> -1

Perhaps a comment pointing to the discussion of these in the manual would be helpful?
