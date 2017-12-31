From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 31 Dec 2017 02:03:48 +0000
Message-ID: <26805.rc159132457@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc159116372@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc159116372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r159132457
X-GitHub-Login: Ericson2314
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

Eh probably not, but it's a start. Originally this had to be part of this PR because it used `findInputs`. Now it no longer does so I guess I could just wait but I already merged https://github.com/NixOS/nixpkgs/pull/33188. At least it has value reducing complexity for native, too.
