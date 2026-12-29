From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 19:36:50 +0000
Message-ID: <596488.rc5090253840@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5088174630@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5088174630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5090253840
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

This is for library forwarding, unrelated to this PR (I have been trying to separate it out to be more clean for a while, after this PR maybe I finally make a PR for it and some other cleanups)
