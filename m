From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlib: improve AVX configuration
Date: Sun, 03 Mar 2019 14:36:40 +0000
Message-ID: <56786.rc261870188@nixpkgs.nixlore.dev>
In-Reply-To: <56786.rc261869367@nixpkgs.nixlore.dev>
References: <56786@nixpkgs.nixlore.dev> <56786.rc261869367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56786#discussion_r261870188
X-GitHub-Login: Ma27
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

you're right, fixed.
