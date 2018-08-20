From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Purge `stdenv.platform` and top-level `platform`
Date: Mon, 20 Aug 2018 19:50:43 +0000
Message-ID: <45403.rc211386108@nixpkgs.nixlore.dev>
In-Reply-To: <45403.patch.7d85ade0ccf4@nixpkgs.nixlore.dev>
References: <45403@nixpkgs.nixlore.dev> <45403.patch.7d85ade0ccf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45403#discussion_r211386108
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -28,7 +28,7 @@ with lib;
>        ++ (if pkgs.stdenv.system == "aarch64-linux"
>            then []
>            else [ pkgs.grub2 pkgs.syslinux ]);
> -    system.boot.loader.kernelFile = pkgs.stdenv.platform.kernelTarget;
> +    system.boot.loader.kernelFile = pkgs.stdenv.hostPlatform.platform.kernelTarget;

I'll do that separately, one change at a time :). But thanks for catching!
