From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: support darwin
Date: Wed, 01 Apr 2020 06:30:18 +0000
Message-ID: <83914.rc401383431@nixpkgs.nixlore.dev>
In-Reply-To: <83914.patch.cacbbe92bf7c@nixpkgs.nixlore.dev>
References: <83914@nixpkgs.nixlore.dev> <83914.patch.cacbbe92bf7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83914#discussion_r401383431
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/gwyddion/default.nix b/pkgs/applications/science/chemistry/gwyddion/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
>    
>    buildInputs = with stdenv.lib;
>      [ gtk2 fftw ] ++
> -    optionals openglSupport [gnome2.gtkglext] ++
> +    optional (openglSupport && (!stdenv.hostPlatform.isDarwin)) gnome2.gtkglext ++

Why not instead change `openglSupport ? true` to `openglSupport ? !stdenv.isDarwin`.
