From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/texlive: Fix texlive pstricks
Date: Wed, 22 Apr 2020 16:31:38 +0000
Message-ID: <85736.rc413133260@nixpkgs.nixlore.dev>
In-Reply-To: <85736.patch.bb79233b94bd@nixpkgs.nixlore.dev>
References: <85736@nixpkgs.nixlore.dev> <85736.patch.bb79233b94bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85736#discussion_r413133260
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -76,6 +76,15 @@ let
> [...]
>        })
> +
> +      # Needed for ghostscript>=9.50
> +      (fetchpatch {
> +        name = "xdvipdfm-fix.patch";
> +        url = "https://www.tug.org/svn/texlive/trunk/Build/source/texk/dvipdfm-x/spc_dvips.c?view=patch&r1=52765&r2=52764&pathrev=52765";
> +        sha256 = "0qvrc7yxhbl5f4g340z8aql388bwib0m2gxd473skbmviy5bjr3f";
> +        excludes = [ "texk/dvipdfm-x/ChangeLog" ];

You don't actually need to exclude changelog for this url, it's already excluded in the original.
