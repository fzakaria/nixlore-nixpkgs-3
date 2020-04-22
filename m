From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/texlive: Fix texlive pstricks
Date: Wed, 22 Apr 2020 02:50:36 +0000
Message-ID: <85736.rc412629838@nixpkgs.nixlore.dev>
In-Reply-To: <85736.patch.bb79233b94bd@nixpkgs.nixlore.dev>
References: <85736@nixpkgs.nixlore.dev> <85736.patch.bb79233b94bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85736#discussion_r412629838
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -76,6 +76,9 @@ let
>          url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/texlive-poppler-0.86.patch?h=packages/texlive-bin&id=60244e41bb6f1501e8ed1fc9e6b7ba8d3f283398";
>          sha256 = "0pdvhaqc3zgz7hp0x3a4qs0nh26fkvgmr6w1cjljqhp1nyiw2f1l";
>        })
> +
> +      # Needed for ghostscript>=9.50
> +      ./xdvipdfmx-fix.patch

Can we fetch `https://www.tug.org/svn/texlive/trunk/Build/source/texk/dvipdfm-x/spc_dvips.c?view=patch&r1=52765&r2=52764&pathrev=52765` using `fetchpatch` instead?
