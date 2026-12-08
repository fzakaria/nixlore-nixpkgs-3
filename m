From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Tue, 08 Dec 2026 01:15:11 +0000
Message-ID: <598757.rc4834500023@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4826048998@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4826048998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4834500023
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208011511.F_F54Ph2kfTkd1HOrlALzj6JazWG_vy8KNhw92Lb4B4@z>

> diff --git a/pkgs/development/rocm-modules/10/clr/default.nix b/pkgs/development/rocm-modules/10/clr/default.nix
> @@ -212,6 +212,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Upstream installs opencl in /etc to support their CI, remove it from $out
> +    # https://github.com/ROCm/rocm-systems/blob/therock-10.1/projects/clr/opencl/CMakeLists.txt#L124-L143
> +    rm -r $out/etc/OpenCL  $out/etc/ld.so.conf.d
> +    rmdir $out/etc
> +
>      # Replace rocm-opencl-icd functionality
>      mkdir -p $icd/etc/OpenCL/vendors
>      echo "$out/lib/libamdocl64.so" > $icd/etc/OpenCL/vendors/amdocl64.icd

Sorry, I don't follow. Which part do you think should change given this particular line isn't changing from the /7 version?
