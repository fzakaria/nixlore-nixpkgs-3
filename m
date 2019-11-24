From: "Dema" <Dema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netgen-mesher: init at version 6.2.2004
Date: Sun, 24 Nov 2019 20:21:38 +0000
Message-ID: <73932.rc349944599@nixpkgs.nixlore.dev>
In-Reply-To: <73932.rc349940142@nixpkgs.nixlore.dev>
References: <73932@nixpkgs.nixlore.dev> <73932.rc349940142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73932#discussion_r349944599
X-GitHub-Login: Dema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/geometry/netgen-mesher/default.nix b/pkgs/applications/science/geometry/netgen-mesher/default.nix
> @@ -0,0 +1,33 @@
> +{stdenv, fetchgit, cmake, python3, opencascade, tcl, tk, libjpeg, zlib, mesa, libGLU, xorg, ffmpeg, pybind11 }: 
> +
> +stdenv.mkDerivation rec {
> +  pname = "netgen-mesher";
> +  
> +  version="6.2.1909";
> +
> +  src = fetchgit {

I tried, but turns out it uses git submodules, so fetchFromGitHub won't work here. Maybe I could try to do some shallow cloning if it is supported by fetchgit..
