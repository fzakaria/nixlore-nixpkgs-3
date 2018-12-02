From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Sun, 02 Dec 2018 18:49:28 +0000
Message-ID: <51397.rc238109600@nixpkgs.nixlore.dev>
In-Reply-To: <51397.patch.ad27b068d7fe@nixpkgs.nixlore.dev>
References: <51397@nixpkgs.nixlore.dev> <51397.patch.ad27b068d7fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397#discussion_r238109600
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -50,7 +50,7 @@ let
>      finalCfg = {
>        name = "NixOS ${config.system.nixos.label}${config.isoImage.appendToMenuLabel}";
>        params = "init=${config.system.build.toplevel}/init ${additional} ${toString config.boot.kernelParams}";
> -      image = "/boot/bzImage";
> +      image = "/boot//${config.system.boot.loader.kernelFile}";

```suggestion
      image = "/boot/${config.system.boot.loader.kernelFile}";
```
