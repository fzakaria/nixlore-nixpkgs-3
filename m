From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Thu, 11 Apr 2019 09:09:30 +0000
Message-ID: <59292.rc274328849@nixpkgs.nixlore.dev>
In-Reply-To: <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r274328849
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, postgresql, perl, cmake, gcc, boost, gmp, cgal, mpfr }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pgrouting";
> +  version = "2.6.2";
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ postgresql perl gcc boost gmp cgal mpfr ];

gcc is provided by the stdenv so you don't need to mention it in buildInputs.
Also perl in not referenced in the build products so I imagine it is a build-time dependency which belongs to nativeBuildInputs (please check, nevertheless).
