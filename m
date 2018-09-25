From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added TEXMF variable to environment for tex wrappers, fixes #19279
Date: Tue, 25 Sep 2018 22:40:15 +0000
Message-ID: <47370.rc220378342@nixpkgs.nixlore.dev>
In-Reply-To: <47370.patch.30dab9e72b52@nixpkgs.nixlore.dev>
References: <47370@nixpkgs.nixlore.dev> <47370.patch.30dab9e72b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47370#discussion_r220378342
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -155,7 +155,8 @@ in buildEnv {
>        rm "$link"
>        makeWrapper "$target" "$link" \
>          --prefix PATH : "$out/bin:${perl}/bin" \
> -        --prefix PERL5LIB : "$out/share/texmf/scripts/texlive"
> +        --prefix PERL5LIB : "$out/share/texmf/scripts/texlive" \
> +        --prefix TEXMF : "$out/share/texmf"

I think, this is definitely not a case for ```--prefix```. Maybe ```--suffix``` or ```--set-default```.
