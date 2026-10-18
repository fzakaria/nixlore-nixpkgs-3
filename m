From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Sun, 18 Oct 2026 13:19:56 +0000
Message-ID: <519313.rc4307175773@nixpkgs.nixlore.dev>
In-Reply-To: <519313.patch.48874f244cab@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.patch.48874f244cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r4307175773
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018131956.W0J5UTIUu0Lh8Ja5bIx7h7mu6IXxf5XIC4OeBttaNqc@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -127,8 +128,8 @@ stdenv.mkDerivation {
>            hash = "sha256-wKuO5CUTUuwYvsP46Pz+6fI0yxLNpZv8qlbL0TFkEFE=";
>          });
>  
> -  postPatch = lib.optionalString nvidia_x11.useProfiles ''
> -    sed -i 's,/usr/share/nvidia/,${nvidia_x11.bin}/share/nvidia/,g' src/gtk+-2.x/ctkappprofile.c
> +  postPatch = lib.optionalString useProfiles ''
> +    sed -i 's,/usr/share/nvidia/,/run/current-system/sw/share/nvidia/,g' src/gtk+-2.x/ctkappprofile.c

Is it possible to avoid hardcoding NixOS-specific paths in the package? I agree that resolving the documentation based on the running driver is a good idea. Could we try using XDG_DATA_DIRS for the lookup instead? Since NixOS already adds /run/current-system/sw/share there, this would keep the runtime lookup working without tying the package to NixOS or having a store dependency on the driver.
