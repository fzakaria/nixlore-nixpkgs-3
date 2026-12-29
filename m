From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 15:26:48 +0000
Message-ID: <596488.rc5087613165@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5087613165
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229152648.J7dAuIRlLwaCyRV0pXfrM8vz3WfDNaKMypfgLGN5waQ@z>

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -194,41 +225,67 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.cmakeFeature "X86_DEV_ROOTFS" "${devRootFS}")
> +  ]
> +  ++ lib.optionals isWindows [
> +    (lib.cmakeFeature "CMAKE_DLLTOOL" "${stdenv.cc.targetPrefix}dlltool")
> +    (lib.cmakeFeature "CMAKE_SHARED_LINKER_FLAGS_INIT" "-static -Wl,--file-alignment=4096,/mllvm:-align-loops=1")
> +    # The DLLs link FEX's own CRT
> +    (lib.cmakeFeature "CMAKE_C_STANDARD_LIBRARIES" "")
> +    (lib.cmakeFeature "CMAKE_CXX_STANDARD_LIBRARIES" "")

How many of these features are actually needed? for example I know these two aren't needed, I didn't test other ones but can we find the minimum feature overrides we need?
