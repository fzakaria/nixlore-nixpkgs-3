From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 15 Dec 2026 14:35:37 +0000
Message-ID: <513841.rc4931110905@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3262390537@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3262390537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4931110905
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Removed these unused CMake variables.
