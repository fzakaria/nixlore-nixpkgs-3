From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vapoursynth: R38 -> R39
Date: Sun, 05 Nov 2017 19:21:06 +0000
Message-ID: <31289.rc148967825@nixpkgs.nixlore.dev>
In-Reply-To: <31289.patch.99cf2b6eec33@nixpkgs.nixlore.dev>
References: <31289@nixpkgs.nixlore.dev> <31289.patch.99cf2b6eec33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31289#discussion_r148967825
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
> @@ -11,18 +12,18 @@ with stdenv.lib;
> [...]
> -    sha256 = "0nabl6949s7awy7rnr4ck52v50xr0hwr280fyzsqixgp8w369jn0";
> +    sha256 = "0cw7w8xiwhxhwykydy13m44wm9vn9hrsi30z6017ngga9d84fhqy";
>    };
>  
>    nativeBuildInputs = [ pkgconfig autoreconfHook ];
>    buildInputs = [
> -    zimg libass tesseract yasm
> +    zimg libass tesseract yasm nasm

Are both yasm and nasm are needed, and are not they used as programs and should be listed in `nativeBuildInputs`?
