From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 13:14:29 +0000
Message-ID: <595423.rc4811141606@nixpkgs.nixlore.dev>
In-Reply-To: <595423.patch.fde0ab39d98f@nixpkgs.nixlore.dev>
References: <595423@nixpkgs.nixlore.dev> <595423.patch.fde0ab39d98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595423#discussion_r4811141606
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205131429.tQnLUp30soniTciUlbMKXRdGClKn_sJ3wrZczk_UzHs@z>

> diff --git a/pkgs/by-name/gf/gflags/package.nix b/pkgs/by-name/gf/gflags/package.nix
> @@ -29,6 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = false;
>  
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  passthru.tests = {
> +    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

Upstream hasn't bumped the package version correctly, maybe substitute `set (PACKAGE_VERSION     "2.3.0")`.
