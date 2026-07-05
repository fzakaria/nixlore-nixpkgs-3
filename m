From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Sun, 05 Jul 2026 09:55:41 +0000
Message-ID: <513841.rc3524657768@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.b469a5245ae1@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.b469a5245ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3524657768
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705095541.imX5wMIkxuj5cf9zBSfWeBgfbwb84-wC7SqiShFWUJM@z>

> diff --git a/pkgs/by-name/fa/fastflowlm/package.nix b/pkgs/by-name/fa/fastflowlm/package.nix

```suggestion
    (lib.cmakeFeature "TOKENIZERS_CPP_LIB_PATH" "${lib.getLib tokenizers-cpp}/lib/libtokenizers_cpp.a")
    (lib.cmakeFeature "TOKENIZERS_CPP_INCLUDE_PATH" "${lib.getDev tokenizers-cpp}/include")
    (lib.cmakeFeature "TOKENIZERS_C_LIB_PATH" "${lib.getLib tokenizers-cpp.tokenizers-c}/lib/libtokenizers_c.a")
    (lib.cmakeFeature "FLM_VERSION" finalAttrs.version)
    (lib.cmakeFeature "NPU_VERSION" finalAttrs.version)
    (lib.cmakeFeature "XRT_INCLUDE_DIR" "${lib.getDev xrt.xdna}/include")
    (lib.cmakeFeature "XRT_LIB_DIR" "${lib.getLib xrt.xdna}/lib")
```
