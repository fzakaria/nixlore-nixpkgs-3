From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: configure with more feature flags
Date: Mon, 19 Sep 2016 08:41:10 +0000
Message-ID: <18737.rc79346693@nixpkgs.nixlore.dev>
In-Reply-To: <18737.patch.d7afb872cda9@nixpkgs.nixlore.dev>
References: <18737@nixpkgs.nixlore.dev> <18737.patch.d7afb872cda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18737#discussion_r79346693
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/secp256k1/default.nix b/pkgs/tools/security/secp256k1/default.nix
> @@ -16,7 +16,12 @@ stdenv.mkDerivation rec {
> [...]
> +  configureFlags = [
> +    "--enable-experimental"
> +    "--enable-module-ecdh"
> +    "--enable-module-recovery"
> +    "--enable-module-schnorr"
> +  ];
>  
>    preConfigure = "./autogen.sh";

You should instead use `autoreconfHook` in `nativeBuildInputs`.
