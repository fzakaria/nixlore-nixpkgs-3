From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vertex-theme: 20160329 -> 20161009
Date: Fri, 14 Oct 2016 17:04:24 +0000
Message-ID: <19541.rc83462170@nixpkgs.nixlore.dev>
In-Reply-To: <19541.rc83459166@nixpkgs.nixlore.dev>
References: <19541@nixpkgs.nixlore.dev> <19541.rc83459166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19541#discussion_r83462170
X-GitHub-Login: romildo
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

@rycee I think that following the upstream name (`vertex-theme`) is better. But it is not that important and I can revert to the previous name. I will make a PR for that.
