From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numcodecs: Fix avx2 meson flag function
Date: Wed, 30 Dec 2026 23:09:46 +0000
Message-ID: <609589.rc5104032406@nixpkgs.nixlore.dev>
In-Reply-To: <609589.rc5103705334@nixpkgs.nixlore.dev>
References: <609589@nixpkgs.nixlore.dev> <609589.rc5103705334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609589#discussion_r5104032406
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
> @@ -78,7 +78,7 @@ buildPythonPackage (finalAttrs: {
>      zstd
>    ];
>    mesonFlags = [
> -    (lib.mesonBool "avx2" (stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.avx2Support))
> +    (lib.mesonEnable "avx2" (stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.avx2Support))

You are right again!
