From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-boot: 2017.11 -> v2018.03-rc3
Date: Mon, 05 Mar 2018 16:04:12 +0000
Message-ID: <36340.rc172236823@nixpkgs.nixlore.dev>
In-Reply-To: <36340.patch.bad4d4c7dd9b@nixpkgs.nixlore.dev>
References: <36340@nixpkgs.nixlore.dev> <36340.patch.bad4d4c7dd9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36340#discussion_r172236823
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -150,12 +152,18 @@ in rec {
> [...]
> -  ubootQemuArm = buildUBoot rec {
> +  ubootQemuArm_32bit = buildUBoot rec {
>      defconfig = "qemu_arm_defconfig";
>      targetPlatforms = ["armv7l-linux"];
>      filesToInstall = ["u-boot.bin"];
>    };
>  
> +  ubootQemuArm_64bit = buildUBoot rec {

This could be `ubootQemuAarch64`, in Nixpkgs naming 'Arm' always stands for the 32-bit one.
