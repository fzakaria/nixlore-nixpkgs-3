From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 15:13:41 +0000
Message-ID: <44459.rc207711138@nixpkgs.nixlore.dev>
In-Reply-To: <44459.patch.dbdbdaf1c68a@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev> <44459.patch.dbdbdaf1c68a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#discussion_r207711138
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/b2sum/default.nix b/pkgs/tools/security/b2sum/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, openmp }:
> +
> +stdenv.mkDerivation rec {
> +  version = "20160619";

Since this release, upstream has added ARM NEON implementations of BLAKE2b and BLAKE2s which should improve performance on aarch64: https://github.com/BLAKE2/BLAKE2/commit/7965d3e6e1b4193438b8d3a656787587d2579227

Also a bug fix for BLAKE2bp which previously returned incorrect results when `-l` option was set: https://github.com/BLAKE2/BLAKE2/pull/36

To incorporate these changes into Nixpkgs version, could you use version from master?
