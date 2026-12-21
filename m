From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix static cross compilation
Date: Mon, 21 Dec 2026 21:20:22 +0000
Message-ID: <604408.rc5008106129@nixpkgs.nixlore.dev>
In-Reply-To: <604408.rc4984378381@nixpkgs.nixlore.dev>
References: <604408@nixpkgs.nixlore.dev> <604408.rc4984378381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604408#discussion_r5008106129
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -142,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
>        firecracker-static = pkgsStatic.firecracker;
>        static = pkgsStatic.aws-lc;
>        cross = pkgsCross.aarch64-multiplatform.aws-lc;
> +      cross-static = pkgsCross.aarch64-multiplatform.pkgsStatic.aws-lc;

I started looking into this and it goes pretty deep... there have been several issues and PRs trying to fix it already

`pkgsCross` seems to be the trickiest one, but I found a few other things we can start fixing along the way

for example, turns out `pkgsLLVM.pkgsStatic` silently uses GCC instead of Clang, even for the nixos security wrappers, so I'm trying to at least start fixing that https://github.com/NixOS/nixpkgs/pull/604876
