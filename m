From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix static cross compilation
Date: Mon, 21 Dec 2026 20:57:28 +0000
Message-ID: <604408.rc5007845323@nixpkgs.nixlore.dev>
In-Reply-To: <604408.rc4984378381@nixpkgs.nixlore.dev>
References: <604408@nixpkgs.nixlore.dev> <604408.rc4984378381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604408#discussion_r5007845323
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -142,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
>        firecracker-static = pkgsStatic.firecracker;
>        static = pkgsStatic.aws-lc;
>        cross = pkgsCross.aarch64-multiplatform.aws-lc;
> +      cross-static = pkgsCross.aarch64-multiplatform.pkgsStatic.aws-lc;

The package set layers should compose, but in reality they do not unfortunately. There a many weird corners of them and it only sort of works.
