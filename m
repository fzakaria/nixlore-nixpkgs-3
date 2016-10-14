From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vertex-theme: 20160329 -> 20161009
Date: Fri, 14 Oct 2016 16:46:30 +0000
Message-ID: <19541.rc83459166@nixpkgs.nixlore.dev>
In-Reply-To: <19541.patch.6ed72b2c1ac8@nixpkgs.nixlore.dev>
References: <19541@nixpkgs.nixlore.dev> <19541.patch.6ed72b2c1ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19541#discussion_r83459166
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/vertex/default.nix b/pkgs/misc/themes/vertex/default.nix
> @@ -1,33 +1,38 @@
> -{ stdenv, fetchFromGitHub, autoreconfHook, gtk3, pkgconfig }:
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, gnome3, gtk-engine-murrine }:
>  
>  stdenv.mkDerivation rec {
> -  name = "theme-vertex-${version}";
> -  version = "20160329";
> +  name = "${pname}-${version}";

I would prefer to keep the `theme-vertex` name, mainly because changing it would break my NixOS installation. If changing the name is important then an alias should be set up for the old name.

Note, the theme installed by this package are called Vertex, Vertex-Dark, and Vertex-Light. When creating the package I initially used `vertex` as name, later I decided to add `theme-` in the beginning to highlight that this package installs a theme. I put `theme-` in the beginning to make alphanumeric sorting of package names put various themes close together. At the time I was planning on packaging a number of themes but ended up only packaging Vertex :-)
