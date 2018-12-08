From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: 1.1.82.0 -> 1.1.85.0
Date: Sat, 08 Dec 2018 04:28:31 +0000
Message-ID: <51672.rc239993160@nixpkgs.nixlore.dev>
In-Reply-To: <51672.patch.6492af66e1b2@nixpkgs.nixlore.dev>
References: <51672@nixpkgs.nixlore.dev> <51672.patch.6492af66e1b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51672#discussion_r239993160
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -18,6 +19,17 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [ "-DGLSLANG_INSTALL_DIR=${glslang}" ];
>  
> +  # Help vulkan-loader find the validation layers
> +  setupHook = writeText "setup-hook" ''
> +    export VK_LAYER_PATH=@out@/share/vulkan/explicit_layer.d

A more graceful approach here would be to append `@out@/share` to `XDG_DATA_DIRS`, therefore not clobbering the visibility of any other layers in the environment.
