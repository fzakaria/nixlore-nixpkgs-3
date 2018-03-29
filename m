From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Thu, 29 Mar 2018 17:30:33 +0000
Message-ID: <38022.rc178127743@nixpkgs.nixlore.dev>
In-Reply-To: <38022.rc177984495@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.rc177984495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r178127743
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17335,7 +17335,11 @@ with pkgs;
>  
>    qemu-riscv = callPackage ../applications/virtualization/qemu/riscv.nix {};
>  
> -  qgis = callPackage ../applications/gis/qgis {};
> +  qgis-unwrapped = libsForQt5.callPackage ../applications/gis/qgis {

Exposing the unwrapped version in these cases is easiest way (IMO) to enable an overlay changing the source of the application. EG:

* https://github.com/coreyoconnor/nix_configs/commit/c37c85afa312e8ba79f9b96cbd4f49add62a9b56
