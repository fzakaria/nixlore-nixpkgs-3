From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix cross compilation
Date: Thu, 31 Dec 2026 07:07:17 +0000
Message-ID: <607805.rc5106936856@nixpkgs.nixlore.dev>
In-Reply-To: <607805.patch.353583206d1f@nixpkgs.nixlore.dev>
References: <607805@nixpkgs.nixlore.dev> <607805.patch.353583206d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607805#discussion_r5106936856
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231070717.jxjDf8i7dCxMw1zTAUipxmM0nqaGWA1NQ_UjKb-4S4U@z>

> diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
> @@ -46,6 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://git.yoctoproject.org/poky/plain/meta/recipes-devtools/valgrind/valgrind/use-appropriate-march-mcpu-mfpu-for-ARM-test-apps.patch?id=b7a9250590a16f1bdc8c7b563da428df814d4292";
>        sha256 = "sha256-sBZzn98Sf/ETFv8ubivgA6Y6fBNcyR8beB3ICDAyAH0=";
>      })
> +  ]
> +  ++ lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [

Like requested before, apply the patch unconditionally to prevent bitrot.
