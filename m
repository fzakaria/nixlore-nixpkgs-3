From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:30:43 +0000
Message-ID: <598757.rc4826030060@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.7f0ca228b018@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.7f0ca228b018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826030060
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207133043.8qN_rWwfjz0nCcIjBBi3pUN2Qj42bmn0NUw0E4wTmQc@z>

> diff --git a/pkgs/development/rocm-modules/10/hipfft/default.nix b/pkgs/development/rocm-modules/10/hipfft/default.nix
> @@ -64,22 +69,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    cmakeFlags = [
>      "-DCMAKE_C_COMPILER=hipcc"
>      "-DCMAKE_CXX_COMPILER=hipcc"
>      "-DCMAKE_MODULE_PATH=${clr}/lib/cmake/hip"
>      "-DHIP_ROOT_DIR=${clr}"
> -    "-DHIP_PATH=${clr}"

`HIP_` are generally legacy paths. Removed where I noticed.
