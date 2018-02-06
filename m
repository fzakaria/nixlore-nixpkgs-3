From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:49:38 +0000
Message-ID: <34645.rc166192630@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.af6b756d984b@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.af6b756d984b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166192630
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -1,11 +1,33 @@
> [...]
> +  };
>  
> +  cross = if buildPlatform != hostPlatform then hostPlatform else null;
> +in
>  stdenv.mkDerivation rec {
> -  name    = "musl-${version}";
> +  name    = "musl-${version}" +
> +    lib.optionalString (cross != null) "-${cross.config}";

Adapter should already do this, right? (I recently removed redundency from glibc.)
