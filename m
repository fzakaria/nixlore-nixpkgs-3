From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 0.91 -> 1.0
Date: Sun, 08 Jul 2018 00:47:10 +0000
Message-ID: <43159.rc200826438@nixpkgs.nixlore.dev>
In-Reply-To: <43159.patch.a50486f063a3@nixpkgs.nixlore.dev>
References: <43159@nixpkgs.nixlore.dev> <43159.patch.a50486f063a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43159#discussion_r200826438
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
> @@ -1,74 +1,60 @@
> [...]
> -    "-DBUILD_VERSION_DIST_STABLE=ON"
> -    # TODO: use this instead of preConfigure once placeholders land
> -    #"-DVULKAN_LAYER_FOLDER=${placeholder out}/share/vulkan/implicit_layer.d/"
> +    "-DBUILD_VERSION_STABLE=ON"
> +    "-DRENDERDOC_SWIG_PACKAGE=${custom_swig}"
> +    # TODO: add once pyside2 is in nixpkgs
> +    #"-DPYSIDE2_PACKAGE_DIR=${python36Packages.pyside2}"
> +    "-DVULKAN_LAYER_FOLDER=${placeholder "out"}/share/vulkan/implicit_layer.d/"

`placeholder` still can't be used, https://github.com/NixOS/nixpkgs/issues/37875
