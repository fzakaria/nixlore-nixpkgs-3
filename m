From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Fri, 23 Sep 2016 13:01:45 +0000
Message-ID: <14404.rc80239357@nixpkgs.nixlore.dev>
In-Reply-To: <14404.patch.e0e27c83ab2c@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev> <14404.patch.e0e27c83ab2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#discussion_r80239357
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "1.0.26.0";
> +  src = fetchFromGitHub {
> +    owner = "KhronosGroup";
> +    repo = "Vulkan-LoaderAndValidationLayers";
> +    rev = "sdk-${version}";
> +    sha256 = "157m746hc76xrxd3qq0f44f5dy7pjbz8cx74ykqrlbc7rmpjpk58";
> +  };
> +  getRev = name: builtins.substring 0 40 (builtins.readFile "${src}/${name}_revision");

There's a CI error here

`error: cannot read ‘/nix/store/mll9kdy5pi9wirn088zpkh0hj2wk742y-Vulkan-LoaderAndValidationLayers-sdk-1.0.26.0-src/spirv-tools_revision’, since path ‘/nix/store/i5y4wagj1zjbd490ib4qls7zff6adpm2-Vulkan-LoaderAndValidationLayers-sdk-1.0.26.0-src.drv’ is not valid, at /home/travis/build/NixOS/nixpkgs/pkgs/development/libraries/vulkan-loader/default.nix:14:43`
