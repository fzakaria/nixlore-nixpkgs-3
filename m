From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 06 Sep 2019 10:26:40 +0000
Message-ID: <68193.rc321673467@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.57a5752300c3@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.57a5752300c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r321673467
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/default.nix b/nixos/modules/installer/tools/nixos-option/default.nix
> @@ -0,0 +1,8 @@
> +{stdenv, boost, cmake, pkgconfig, nix, ... }:
> +stdenv.mkDerivation rec {
> +  name = "nixos-option";
> +  src = ./.;
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ boost nix ];
> +  enableParallelBuilding = true;

CMake should build in parallel by default.
