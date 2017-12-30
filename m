From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 30 Dec 2017 03:59:10 +0000
Message-ID: <26805.rc159116372@nixpkgs.nixlore.dev>
In-Reply-To: <26805.r86024013@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.r86024013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159116372
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -142,56 +113,57 @@ stdenv.mkDerivation {
> [...]
> -    ++ optional (toolset != null) "--with-toolset=${toolset}";
> +  configurePlatforms = [];
> +  configureFlags = [
> +    "--includedir=$(dev)/include"
> +    "--libdir=$(out)/lib"
> +    (if enablePython then "--with-python=${python.interpreter}" else "--without-python")
> +    (if hostPlatform == buildPlatform then "--with-icu=${icu.dev}" else  "--without-icu")
> +  ] ++ optional (toolset != null) "--with-toolset=${toolset}";

Does this actually work? I found that I needed to do quite a few backflips to get `boost` to cross-compile due to the disaster that is `jam`. See https://github.com/bgamari/nixpkgs/commit/5b60d0eee664152ab54e8b2de801bcc1658eec78.
