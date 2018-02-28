From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Wed, 28 Feb 2018 19:51:41 +0000
Message-ID: <30882.rc171365277@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc152260827@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc152260827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r171365277
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -65,6 +69,16 @@ in rec {
>  
>    ubootTools = buildUBoot rec {
>      defconfig = "allnoconfig";
> +    # This is necessary otherwise the build fails with undefined symbols at link-time.

The failure is of the form,
```
tools/image-host.o: In function `fit_image_setup_sig':
image-host.c:(.text+0x48b): undefined reference to `image_get_checksum_algo'
image-host.c:(.text+0x4a2): undefined reference to `image_get_crypto_algo'
tools/image-host.o: In function `fit_config_get_data':
image-host.c:(.text+0xf13): undefined reference to `fit_region_make_list'
tools/image-host.o: In function `fit_image_setup_sig':
image-host.c:(.text+0x48b): undefined reference to `image_get_checksum_algo'
image-host.c:(.text+0x4a2): undefined reference to `image_get_crypto_algo'
tools/image-host.o: In function `fit_config_get_data':
image-host.c:(.text+0xf13): undefined reference to `fit_region_make_list'
collect2: error: ld returned 1 exit status
collect2: error: ld returned 1 exit status
```
Cloning https://github.com/bgamari/nix-cross-test, removing this hunk from the `nixpkgs` submodule, and then running `nix build -f nixos.nix pkgs.ubootTools` is sufficient to reproduce.
