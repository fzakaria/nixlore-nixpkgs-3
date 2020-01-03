From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix static musl build
Date: Fri, 03 Jan 2020 09:30:20 +0000
Message-ID: <76832.rc362747036@nixpkgs.nixlore.dev>
In-Reply-To: <76832.patch.dc48a3211f3f@nixpkgs.nixlore.dev>
References: <76832@nixpkgs.nixlore.dev> <76832.patch.dc48a3211f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76832#discussion_r362747036
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -60,7 +61,7 @@ let
>        TARGET = setTarget "ATHLON";
>        DYNAMIC_ARCH = true;
>        NO_AVX512 = true;
> -      USE_OPENMP = true;
> +      USE_OPENMP = !stdenv.hostPlatform.isMusl;

just this seems to be sufficient actually to solve the omp issue
