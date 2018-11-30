From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.littler: fix build
Date: Fri, 30 Nov 2018 16:33:39 +0000
Message-ID: <51282.rc237921550@nixpkgs.nixlore.dev>
In-Reply-To: <51282.patch.7ffd86dc348c@nixpkgs.nixlore.dev>
References: <51282@nixpkgs.nixlore.dev> <51282.patch.7ffd86dc348c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51282#discussion_r237921550
X-GitHub-Login: peti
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

Why does this package have to propagate `which`?
