From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.littler: fix build
Date: Fri, 30 Nov 2018 16:53:01 +0000
Message-ID: <51282.rc237928078@nixpkgs.nixlore.dev>
In-Reply-To: <51282.rc237920795@nixpkgs.nixlore.dev>
References: <51282@nixpkgs.nixlore.dev> <51282.rc237920795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51282#discussion_r237928078
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -950,6 +950,18 @@ let
>        preConfigure = "patchShebangs configure";
>      });
>  
> +    littler = old.littler.overrideAttrs (attrs: with pkgs; {
> +      buildInputs = [ pcre lzma zlib bzip2 icu which ] ++ attrs.buildInputs;
> +      propagatedBuildInputs = [ which ] ++ attrs.propagatedBuildInputs;
> +      outputs = [ "out" "man" "doc" ];

Do you think I should just leave split-outputs out (put everything into $out) or that this package should rather do to top-level `all-packages.nix`? It differs from most other R packages in the way that it provides a separate entry point into the R ecosystem.
