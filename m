From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Thu, 13 Dec 2018 00:10:14 +0000
Message-ID: <51397.rc241231942@nixpkgs.nixlore.dev>
In-Reply-To: <51397.rc241219071@nixpkgs.nixlore.dev>
References: <51397@nixpkgs.nixlore.dev> <51397.rc241219071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397#discussion_r241231942
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -50,7 +50,7 @@ let
>      finalCfg = {
>        name = "NixOS ${config.system.nixos.label}${config.isoImage.appendToMenuLabel}";
>        params = "init=${config.system.build.toplevel}/init ${additional} ${toString config.boot.kernelParams}";
> -      image = "/boot/bzImage";
> +      image = "/boot/${config.system.boot.loader.kernelFile}";

I'd prefer not to change it, I'm not too keen on doing a complete refactor while the rest of the file is already using that idiom. Though I agree will be better to use `hostPlatform.kernelTarget` where it is defined later in the file, instead of the conditional I used, but by removing the line and relying on its default value (which is `pkgs.stdenv.hostPlatform.platform.kernelTarget;`).
