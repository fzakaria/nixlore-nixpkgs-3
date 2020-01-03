From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix static musl build
Date: Fri, 03 Jan 2020 09:34:30 +0000
Message-ID: <76832.rc362748270@nixpkgs.nixlore.dev>
In-Reply-To: <76832.patch.dc48a3211f3f@nixpkgs.nixlore.dev>
References: <76832@nixpkgs.nixlore.dev> <76832.patch.dc48a3211f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76832#discussion_r362748270
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -122,15 +123,18 @@ stdenv.mkDerivation rec {
> [...]
>      INTERFACE64 = blas64;
>      NO_STATIC = !enableStatic;
> +    NO_SHARED = !enableShared;
> +    ARCH = stdenv.targetPlatform.platform.kernelArch;
> +    HOSTARCH = stdenv.hostPlatform.platform.kernelArch;
>      CROSS = stdenv.hostPlatform != stdenv.buildPlatform;
> -    HOSTCC = "cc";
> +    HOSTCC = if stdenv.hostPlatform.isMusl then CC else "cc";

this was fixed by using depsBuildBuild
