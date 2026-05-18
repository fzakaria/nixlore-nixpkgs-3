From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:46:03 +0000
Message-ID: <513841.rc3262390537@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262390537
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214603.Fj796nqGZFO4OfkCLc6ioxuGlL2gbM8XPuvi9LL_vuQ@z>

> diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    # Disable aiebu tests that reference the disabled utilities
> +    substituteInPlace src/runtime_src/core/common/aiebu/CMakeLists.txt \
> +      --replace-fail "add_subdirectory(test)" ""
> +  '';
> +
> +  cmakeFlags = [
> +    "-DXRT_NATIVE_BUILD=yes"
> +    "-DXRT_SKIP_SUBMODULE_UPDATE=yes"

```suggestion
    (lib.cmakeBool "XRT_NATIVE_BUILD" true)
    (lib.cmakeBool "XRT_SKIP_SUBMODULE_UPDATE" true)
```
