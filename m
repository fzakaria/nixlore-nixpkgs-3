From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ijs: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 11:53:26 +0000
Message-ID: <595715.rc4810816378@nixpkgs.nixlore.dev>
In-Reply-To: <595715.patch.34964d71e442@nixpkgs.nixlore.dev>
References: <595715@nixpkgs.nixlore.dev> <595715.patch.34964d71e442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595715#discussion_r4810816378
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205115326.-3NpUXCqw33zUpljO0wkgBopmwzRCEBHt29DMhBcf2s@z>

> diff --git a/pkgs/by-name/ij/ijs/package.nix b/pkgs/by-name/ij/ijs/package.nix
> @@ -3,9 +3,10 @@
> [...]
>    ghostscript,
> +  testers,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "ijs";
>    inherit (ghostscript) version src;

Do you think inheriting version here makes sense? It looks like while `ijs` is included in the ghostscript source, it's its own thing with its own version (0.35, as reflected in the `.pc` file, which is why I noticed). Cf. https://github.com/ArtifexSoftware/ghostpdl/tree/master/ijs
