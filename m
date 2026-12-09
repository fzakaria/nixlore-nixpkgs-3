From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Wed, 09 Dec 2026 09:36:42 +0000
Message-ID: <513841.rc4854416908@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3708091524@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3708091524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4854416908
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209093642.868GYiPoPQODz3uFM4OJm2d_kBdtPA4sc05AeuZaWqk@z>

> diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "TOKENIZERS_CPP_LIB_PATH" "${lib.getLib tokenizers-cpp}/lib/libtokenizers_cpp.a")
> +    (lib.cmakeFeature "TOKENIZERS_CPP_INCLUDE_PATH" "${lib.getDev tokenizers-cpp}/include")
> +    (lib.cmakeFeature "TOKENIZERS_C_LIB_PATH" "${lib.getLib tokenizers-cpp.tokenizers-c}/lib/libtokenizers_c.a")
> +    (lib.cmakeFeature "FLM_VERSION" finalAttrs.version)
> +    (lib.cmakeFeature "NPU_VERSION" finalAttrs.version)

Neither: it's the minimum NPU driver version, only used/checked on Windows by flm.
But CMake requires it, so we pass the value from upstream's src/CMakePresets.json (32.0.203.304).

Alternatives would be passing an empty string, or patching upstream so it's only required on Windows.
