From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Low-impact cross fixes, batch 2
Date: Sun, 07 Jan 2018 17:35:37 +0000
Message-ID: <33480.rc160055455@nixpkgs.nixlore.dev>
In-Reply-To: <33480.patch.a37a8d9305f3@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev> <33480.patch.a37a8d9305f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480#discussion_r160055455
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/w3m/default.nix b/pkgs/applications/networking/browsers/w3m/default.nix
> @@ -53,8 +53,12 @@ stdenv.mkDerivation rec {
> [...]
>    hardeningDisable = [ "format" ];
>  
> -  configureFlags = "--with-ssl=${openssl.dev} --with-gc=${boehmgc.dev}"
> -    + optionalString graphicsSupport " --enable-image=${optionalString x11Support "x11,"}fb";
> +  configureFlags =
> +    [ "--with-ssl=${openssl.dev}" "--with-gc=${boehmgc.dev}" ]
> +    ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +      "ac_cv_func_setpgrp_void=yes"

While we're checking things. I found I needed a lot less of these configure test overrides than @bgamari, so maybe pull this out initially?
