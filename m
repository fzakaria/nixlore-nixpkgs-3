From: "cgevans" <cgevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: support darwin
Date: Wed, 01 Apr 2020 06:36:27 +0000
Message-ID: <83914.rc401385743@nixpkgs.nixlore.dev>
In-Reply-To: <83914.rc401383431@nixpkgs.nixlore.dev>
References: <83914@nixpkgs.nixlore.dev> <83914.rc401383431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83914#discussion_r401385743
X-GitHub-Login: cgevans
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

Because I hadn't thought of that... thank you.
