From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [nixos-20.03] pingus: 0.7.6 -> unstable
Date: Fri, 10 Apr 2020 20:15:50 +0000
Message-ID: <84918.rc406924024@nixpkgs.nixlore.dev>
In-Reply-To: <84918.rc406908536@nixpkgs.nixlore.dev>
References: <84918@nixpkgs.nixlore.dev> <84918.rc406908536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84918#discussion_r406924024
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pingus/default.nix b/pkgs/games/pingus/default.nix
> @@ -1,34 +1,19 @@
> [...]
> +{stdenv, fetchgit, cmake, SDL2, SDL2_image, boost, libpng, SDL2_mixer
> +, pkgconfig, libGLU, libGL, git, jsoncpp }:
> +stdenv.mkDerivation rec {
> +  pname = "pingus";
> +  version = "unstable-0.7.6.0.20191104";
> +
> +  nativeBuildInputs = [ pkgconfig git ];
> +  buildInputs = [ cmake SDL2 SDL2_image boost libpng SDL2_mixer libGLU libGL jsoncpp ];

Agreed, so maybe this PR should wait until a new PR against `master` is merged.
