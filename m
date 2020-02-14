From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Fri, 14 Feb 2020 04:27:10 +0000
Message-ID: <80075.rc379245867@nixpkgs.nixlore.dev>
In-Reply-To: <80075.rc379228240@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.rc379228240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379245867
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -0,0 +1,72 @@
> +{ buildGoPackage, fetchFromGitHub, fetchurl, glfw, libGL, libX11, libXcursor, libXi,
> +  libXinerama, libXrandr, libXxf86vm, makeWrapper, pkgconfig, stdenv, unzip}:
> +
> +buildGoPackage rec {

It seems to have a sub-module under https://github.com/go-flutter-desktop/hover/tree/master/assets/app and `buildGoModule` cannot handle sub-modules yet. The workaround here is to build only the root of the project using `subPackages = [ "." ];`.
