From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/stage-1, nixos/f2fs: added F2FS resizing
Date: Tue, 19 Jun 2018 11:19:17 +0000
Message-ID: <42183.rc196384150@nixpkgs.nixlore.dev>
In-Reply-To: <42183.rc196383601@nixpkgs.nixlore.dev>
References: <42183@nixpkgs.nixlore.dev> <42183.rc196383601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42183#discussion_r196384150
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -128,6 +128,13 @@ let
>          copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/resize2fs
>        ''}
>  
> +      # Copy f2fs-tools' fsck and resize if needed
> +      ${optionalString (any (fs: fs.autoResize) (filter (x: x.fsType == "f2fs") fileSystems)) ''

Oops. Didn't consider the obvious fact that && stands for logical AND operation. One sec, will push the updated version!
