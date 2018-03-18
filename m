From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-orienteering-mapper: init at 0.8.1
Date: Sun, 18 Mar 2018 17:59:25 +0000
Message-ID: <37326.rc175297745@nixpkgs.nixlore.dev>
In-Reply-To: <37326.rc175297639@nixpkgs.nixlore.dev>
References: <37326@nixpkgs.nixlore.dev> <37326.rc175297639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37326#discussion_r175297745
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clipper/default.nix b/pkgs/development/libraries/clipper/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, cmake, ninja, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  version = "6.4.2";
> +  name = "Clipper-${version}";
> +  src = fetchurl {
> +    url = "https://download.sourceforge.net/project/polyclipping/clipper_ver${version}.zip";

Something like `mirror://sourceforge/polyclipping/clipper_ver${version}.zip`
