From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 06 Sep 2019 17:21:43 +0000
Message-ID: <68193.rc321833139@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.57a5752300c3@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.57a5752300c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r321833139
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/default.nix b/nixos/modules/installer/tools/nixos-option/default.nix
> @@ -0,0 +1,7 @@
> +{stdenv, boost, cmake, pkgconfig, nix, ... }:
> +stdenv.mkDerivation rec {
> +  name = "nixos-option";
> +  src = ./.;
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ boost nix ];
> +}

`meta.license` should be added. In this case, because code from Nix is taken (LGPL 2.1).

Would it make sense to unpack the Nix source and copy it from there or does that make it too complex?
