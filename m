From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: 1.1.82.0 -> 1.1.85.0
Date: Sat, 08 Dec 2018 05:10:02 +0000
Message-ID: <51672.rc239994097@nixpkgs.nixlore.dev>
In-Reply-To: <51672.rc239993184@nixpkgs.nixlore.dev>
References: <51672@nixpkgs.nixlore.dev> <51672.rc239993184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51672#discussion_r239994097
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

I found that not to work as I want. Specifically, if you add `vulkan-validation-layers` to your `buildInputs`, then enter a `nix-shell` to work on your program, the environment variable is not updated by `shellHook`. If you want to work on `vulkan-validation-layers` itself, by some mechanism like `nix-shell '<nixpkgs>' -A vulkan-validation-layers`, then, yes, it does get set (though then the use of `@out@` is no longer correct).

As a user, I certainly want the layers found when I take `vulkan-validation-layers` as a dependency, but perhaps I am thinking too narrowly and there is some setup where you only want the layers when working directly on the `vulkan-validation-layers` derivation.
