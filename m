From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Sat, 22 Oct 2016 09:39:29 +0000
Message-ID: <14404.rc84573799@nixpkgs.nixlore.dev>
In-Reply-To: <14404.rc80239357@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev> <14404.rc80239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#discussion_r84573799
X-GitHub-Login: vcunat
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

I converted the checks to run-time to resolve this: a307021
