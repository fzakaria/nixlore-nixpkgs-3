From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viu: init at 0.1 (fixes #60831)
Date: Sat, 04 May 2019 04:10:04 +0000
Message-ID: <60901.rc280968438@nixpkgs.nixlore.dev>
In-Reply-To: <60901.patch.b67e9f3958c4@nixpkgs.nixlore.dev>
References: <60901@nixpkgs.nixlore.dev> <60901.patch.b67e9f3958c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60901#discussion_r280968438
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/viu/default.nix b/pkgs/tools/graphics/viu/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, rustPlatform, fetchFromGitHub, cmake, pkgconfig, zlib }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "viu-${version}";

Please change to `pname = "viu";`
