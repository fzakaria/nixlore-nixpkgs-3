From: "allonsy" <allonsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Git-Town Package
Date: Sun, 27 Jan 2019 22:34:12 +0000
Message-ID: <54732.rc251258541@nixpkgs.nixlore.dev>
In-Reply-To: <54732.rc251256543@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev> <54732.rc251256543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732#discussion_r251258541
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
> @@ -0,0 +1,18 @@
> +let 
> +  sha_hash = (import ./sha.nix);
> +  version = (import ./version.nix);
> +in
> +
> +{ stdenv, fetchurl, go}:
> +
> +  stdenv.mkDerivation {

Changed to use buildGoPackage
