From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gpu: init at 20190124
Date: Mon, 01 Jul 2019 17:34:27 +0000
Message-ID: <63608.rc299147091@nixpkgs.nixlore.dev>
In-Reply-To: <63608.patch.e72a02e68ce8@nixpkgs.nixlore.dev>
References: <63608@nixpkgs.nixlore.dev> <63608.patch.e72a02e68ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63608#discussion_r299147091
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_gpu/default.nix b/pkgs/development/libraries/SDL_gpu/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, cmake, SDL2, libGLU }:
> +
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

This is already implied because you set `pname` and `version`, so you can entirely omit the `name` declaration.
