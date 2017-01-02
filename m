From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chase: init at 0.5.2
Date: Mon, 02 Jan 2017 19:00:57 +0000
Message-ID: <21590.rc94339873@nixpkgs.nixlore.dev>
In-Reply-To: <21590.patch.68a6c47c0998@nixpkgs.nixlore.dev>
References: <21590@nixpkgs.nixlore.dev> <21590.patch.68a6c47c0998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21590#discussion_r94339873
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/chase/default.nix b/pkgs/tools/system/chase/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl ,pkgconfig, libatomic_ops , boehmgc , ... }:
> +
> +stdenv.mkDerivation rec {
> +  name = "chase_0.5.2.orig";
> +
> +  buildInputs = [ pkgconfig libatomic_ops boehmgc ] ;
> +  src = fetchurl {
> +    url = "http://ftp.stw-bonn.de/debian/pool/main/c/chase/${name}.tar.gz";

Please use `mirror://debian`
