From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: init at 0.8.252
Date: Thu, 23 Apr 2020 02:40:45 +0000
Message-ID: <85553.rc413466756@nixpkgs.nixlore.dev>
In-Reply-To: <85553.patch.e0e6bae04711@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev> <85553.patch.e0e6bae04711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553#discussion_r413466756
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audec/default.nix b/pkgs/development/libraries/audec/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, libsndfile, libsamplerate, meson, ninja, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "audec";
> +  version = "0.2";
> +
> +  src = fetchurl {
> +    url =  "https://git.zrythm.org/cgit/libaudec/snapshot/libaudec-${version}.tar.gz";

This sounds like generated tarball. `fetchgit` will likely be more reliable since it hashes the directory tree instead of the tarball.
