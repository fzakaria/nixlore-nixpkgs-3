From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 16:18:17 +0000
Message-ID: <596488.rc5088174630@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5088174630
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229161817.C4FO5qTinzp-F8mzEccO5RtywyvPpZxZ1X4h1ZPlqlg@z>

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -194,41 +225,67 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ++ lib.optionals isLinux [
> +      xxhash
> +      fmt
> +      libxml2
> +      openssl
> +      range-v3
> +      pkgsCross64.buildPackages.clang
> +      pkgsCross32.buildPackages.clang

Does fex really require both *_64 and *_32 types of clang to build?
