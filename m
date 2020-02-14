From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Fri, 14 Feb 2020 21:01:12 +0000
Message-ID: <80075.rc379642430@nixpkgs.nixlore.dev>
In-Reply-To: <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379642430
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -1,27 +1,26 @@
> [...]
> +{ buildGoModule, fetchFromGitHub, fetchurl, glfw, libGL, libX11, libXcursor, libXi,
>    libXinerama, libXrandr, libXxf86vm, makeWrapper, pkgconfig, stdenv, unzip}:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    pname = "hover";
>    version = "unstable-2020-01-23";
>    rev = "a6f11fe3c4946c9e7cce75360902bd79a077ccf4";

this is only used once, please just inline it in src
```suggestion
```
