From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] several MINC additions/updates in separate commits: libminc, minc-tools, minc-widgets, N3, inormalize, EBTKS, mni_autoreg, and some Perl modules
Date: Tue, 26 Sep 2017 05:49:49 +0000
Message-ID: <29782.rc140962267@nixpkgs.nixlore.dev>
In-Reply-To: <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
References: <29782@nixpkgs.nixlore.dev> <29782.patch.82a0996beeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29782#discussion_r140962267
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/minc-tools/default.nix b/pkgs/applications/science/biology/minc-tools/default.nix
> @@ -1,21 +1,29 @@
> -{ stdenv, fetchurl, perl, cmake, flex, bison, libminc }:
> +{ stdenv, fetchFromGitHub, cmake, makeWrapper, flex, bison, perl, TextFormat, libminc, libjpeg, zlib }:
>  
>  stdenv.mkDerivation rec {
> -  _name = "minc-tools";
> -  name  = "${_name}-2.3.00";
> +  pname = "minc-tools";
> +  name  = "${pname}-2.3.01";

Again, the version number here doesn't seem to correspond to the git revision. For 2.3.01, the git revision seems to be `e382598`, even though there's no `2.3.01` tag.
