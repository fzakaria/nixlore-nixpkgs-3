From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix static cross compilation
Date: Fri, 18 Dec 2026 23:07:14 +0000
Message-ID: <604408.rc4984378381@nixpkgs.nixlore.dev>
In-Reply-To: <604408.patch.f4843ed6677c@nixpkgs.nixlore.dev>
References: <604408@nixpkgs.nixlore.dev> <604408.patch.f4843ed6677c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604408#discussion_r4984378381
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218230714.03pIz6oh26IQt-gm0GLy6fOwFXf944J3_2eO2OEnMM8@z>

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -142,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
>        firecracker-static = pkgsStatic.firecracker;
>        static = pkgsStatic.aws-lc;
>        cross = pkgsCross.aarch64-multiplatform.aws-lc;
> +      cross-static = pkgsCross.aarch64-multiplatform.pkgsStatic.aws-lc;

Note for others testing... this order is, unfortunately, load-bearing. If placed second, pkgsCross seems to entirely override pkgsStatic. Despite the fact I'm pretty sure these overlays are supposed to compose equivalently either direction?
