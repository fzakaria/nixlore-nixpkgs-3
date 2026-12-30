From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numcodecs: Fix avx2 meson flag function
Date: Wed, 30 Dec 2026 22:26:51 +0000
Message-ID: <609589.rc5103705334@nixpkgs.nixlore.dev>
In-Reply-To: <609589.patch.764fe59f1cf2@nixpkgs.nixlore.dev>
References: <609589@nixpkgs.nixlore.dev> <609589.patch.764fe59f1cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609589#discussion_r5103705334
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230222651.ruFwy7GjpCG3YQzcdB4Eib4EayYTSKn5zwhY5fMcz2U@z>

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix
> @@ -78,7 +78,7 @@ buildPythonPackage (finalAttrs: {
>      zstd
>    ];
>    mesonFlags = [
> -    (lib.mesonBool "avx2" (stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.avx2Support))
> +    (lib.mesonEnable "avx2" (stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.avx2Support))

I'm trying it now, but isn't the logic backwards? Why is the `!` there?
