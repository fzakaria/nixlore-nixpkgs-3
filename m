From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: 1.1.82.0 -> 1.1.85.0
Date: Sat, 08 Dec 2018 04:37:40 +0000
Message-ID: <51672.rc239993335@nixpkgs.nixlore.dev>
In-Reply-To: <51672.rc239993184@nixpkgs.nixlore.dev>
References: <51672@nixpkgs.nixlore.dev> <51672.rc239993184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51672#discussion_r239993335
X-GitHub-Login: acowley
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

The `setupHook` affects the environment in a `nix-shell`, so if I am building and running a program under development in a `nix-shell`, this lines things up to work.
