From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.littler: fix build
Date: Fri, 30 Nov 2018 17:09:20 +0000
Message-ID: <51282.rc237933736@nixpkgs.nixlore.dev>
In-Reply-To: <51282.rc237921550@nixpkgs.nixlore.dev>
References: <51282@nixpkgs.nixlore.dev> <51282.rc237921550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51282#discussion_r237933736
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

Because it won't build otherwise. Example error output in case this is left out:
```
** testing if installed package can be loaded
Error: package or namespace load failed for 'littler':
 .onAttach failed in attachNamespace() for 'littler', details:
  call: system(paste(which, shQuote(names[i])), intern = TRUE, ignore.stderr = TRUE)
  error: error in running command
Error: loading failed
```

Taking it one level back it seems that access to `which` is actually a core dependency of R. There are 15+ package overrides present in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/default.nix that put `which` into propagatedBuildInputs on a per-package basis. Perhaps it would even cleaner to move `which` from `buildInputs` to `propagatedBuildInputs` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/R/default.nix#L18. Thoughts?
