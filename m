From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netgen-mesher: init at version 6.2.2004
Date: Sun, 24 Nov 2019 20:31:43 +0000
Message-ID: <73932.rc349945186@nixpkgs.nixlore.dev>
In-Reply-To: <73932.rc349940142@nixpkgs.nixlore.dev>
References: <73932@nixpkgs.nixlore.dev> <73932.rc349940142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73932#discussion_r349945186
X-GitHub-Login: risicle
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

Oh... I was under the impression `fetchgit` would only fetch submodules if `fetchSubmodules` was specifically set - but looks like it's default `true`.

Would be good to either explicitly set this to `true` or leave a comment with the reason for this.
