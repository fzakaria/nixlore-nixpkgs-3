From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.littler: fix build
Date: Fri, 30 Nov 2018 17:10:05 +0000
Message-ID: <51282.rc237934027@nixpkgs.nixlore.dev>
In-Reply-To: <51282.rc237923121@nixpkgs.nixlore.dev>
References: <51282@nixpkgs.nixlore.dev> <51282.rc237923121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51282#discussion_r237934027
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -950,6 +950,18 @@ let
> [...]
>      });
>  
> +    littler = old.littler.overrideAttrs (attrs: with pkgs; {
> +      buildInputs = [ pcre lzma zlib bzip2 icu which ] ++ attrs.buildInputs;
> +      propagatedBuildInputs = [ which ] ++ attrs.propagatedBuildInputs;
> +      outputs = [ "out" "man" "doc" ];
> +      postInstall = ''
> +        install -D inst/bin/r $out/bin/r

Yeah, I'll clean it up. But we should probably decide upon the questions at top.
