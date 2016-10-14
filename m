From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vertex-theme: 20160329 -> 20161009
Date: Fri, 14 Oct 2016 17:32:41 +0000
Message-ID: <19541.rc83466585@nixpkgs.nixlore.dev>
In-Reply-To: <19541.rc83459166@nixpkgs.nixlore.dev>
References: <19541@nixpkgs.nixlore.dev> <19541.rc83459166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19541#discussion_r83466585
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

My understanding is that the upstream name of the theme is "Vertex", it is only the repository name that is "vertex-theme". So my concern about naming the package `vertex-theme` is that we are naming it after the upstream repository name and not the actual upstream project name :-)

Also, there has been a discussion in https://github.com/NixOS/nixpkgs/pull/18928#discussion_r80413881 about renaming font packages to `fonts-XYZ` and if that goes through it might be reasonable to do something similar for various themes?

Sorry if I'm sounding a bit confused here, it has been a long day and my brain is getting a bit soft.
