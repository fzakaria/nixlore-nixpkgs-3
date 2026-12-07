From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:49:23 +0000
Message-ID: <598757.rc4826255354@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.e9d2c51f2bf9@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.e9d2c51f2bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826255354
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207134923.TlHkV0PMQn5hvEpLmnG4k2hQnk_fzCkOYOtndNRBu4Y@z>

> diff --git a/pkgs/development/rocm-modules/10/rccl/default.nix b/pkgs/development/rocm-modules/10/rccl/default.nix
> @@ -116,15 +112,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    env.LDFLAGS = "${san}";
>    postPatch = ''
>      patchShebangs src tools
> -    substituteInPlace CMakeLists.txt \
> -      --replace-fail '${"\${HOST_OS_ID}"}' '"ubuntu"' \
> -      --replace-fail 'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIR})' \
> -      'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIRS})'
> +    ${lib.optionalString buildTests ''

Where testing code is added I keep it separated as such. During the initial work I removed several instances of `substitueInPlace` that only applied when building tests. Here is an example where one needed to be added back. I did not attempt to isolate all the optional build deps/flags/fixes for all packages. Only for ones that had broken builds.
