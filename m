From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: configure with more feature flags
Date: Mon, 19 Sep 2016 06:26:00 +0000
Message-ID: <18737.rc79332059@nixpkgs.nixlore.dev>
In-Reply-To: <18737.patch.d7afb872cda9@nixpkgs.nixlore.dev>
References: <18737@nixpkgs.nixlore.dev> <18737.patch.d7afb872cda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18737#discussion_r79332059
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/secp256k1/default.nix b/pkgs/tools/security/secp256k1/default.nix
> @@ -16,7 +16,12 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ autoconf automake libtool ];
>  
> -  configureFlags = [ "--enable-module-recovery" ];
> +  configureFlags = [
> +    "--enable-experimental"

Does it make sense to make these flags optional? I mean, when I see `experimental`, I doubt it should be enabled by default.
