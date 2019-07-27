From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccextractor: init at 0.88
Date: Sat, 27 Jul 2019 10:44:22 +0000
Message-ID: <65450.rc307961570@nixpkgs.nixlore.dev>
In-Reply-To: <65450.patch.467b92cf3241@nixpkgs.nixlore.dev>
References: <65450@nixpkgs.nixlore.dev> <65450.patch.467b92cf3241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65450#discussion_r307961570
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ccextractor/default.nix b/pkgs/applications/video/ccextractor/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub , pkgconfig, cmake
> +, glew, glfw3, leptonica, tesseract3, zlib }:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec {
> +  name = "ccextractor-${version}";

Please set to `pname = "ccextractor";` and then `name` will be taken care of for you.
