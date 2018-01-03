From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Correct boost configure phase when enablePython is false
Date: Wed, 03 Jan 2018 22:11:51 +0000
Message-ID: <33393.rc159540951@nixpkgs.nixlore.dev>
In-Reply-To: <33393.patch.35462db2e3c0@nixpkgs.nixlore.dev>
References: <33393@nixpkgs.nixlore.dev> <33393.patch.35462db2e3c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33393#discussion_r159540951
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -125,9 +125,9 @@ stdenv.mkDerivation {
>    configureFlags = [
>      "--includedir=$(dev)/include"
>      "--libdir=$(out)/lib"
> -    (if enablePython then "--with-python=${python.interpreter}" else "--without-python")
> -    (if hostPlatform == buildPlatform then "--with-icu=${icu.dev}" else  "--without-icu")
> -  ] ++ optional (toolset != null) "--with-toolset=${toolset}";
> +  ] ++ optional enablePython "--with-python=${python.interpreter}"

Also n.b. the `] ++`, despite the weird indent, is somewhat idiomatic.
