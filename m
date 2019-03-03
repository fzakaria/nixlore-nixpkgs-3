From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlib: improve AVX configuration
Date: Sun, 03 Mar 2019 14:16:24 +0000
Message-ID: <56786.rc261869367@nixpkgs.nixlore.dev>
In-Reply-To: <56786.patch.9732c4422591@nixpkgs.nixlore.dev>
References: <56786@nixpkgs.nixlore.dev> <56786.patch.9732c4422591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56786#discussion_r261869367
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
> @@ -1,5 +1,8 @@
>  { stdenv, lib, fetchFromGitHub, cmake, pkgconfig, libpng, libjpeg
>  , guiSupport ? false, libX11
> +
> +  # see http://dlib.net/compile.html
> +, avxInstructions ? true

`avxSupport` to be in line with other derivations
