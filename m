From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] iso-image: make reproducible by not relying on mcopy's readdir
Date: Sun, 15 Sep 2019 16:37:25 +0000
Message-ID: <58694.rc324471341@nixpkgs.nixlore.dev>
In-Reply-To: <58694.patch.3f723203b69e@nixpkgs.nixlore.dev>
References: <58694@nixpkgs.nixlore.dev> <58694.patch.3f723203b69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58694#discussion_r324471341
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -356,8 +359,16 @@ let
> [...]
> +
> +      # Make the filesystem
>        ${pkgs.libfaketime}/bin/faketime "2000-01-01 00:00:00" ${pkgs.dosfstools}/sbin/mkfs.vfat -i 12345678 -n EFIBOOT "$out"
> -      mcopy -psvm -i "$out" ./EFI ./boot ::
> +
> +      # Copy the files
> +      # Note: we can't use mcopy's recursive copying as it uses `readdir` order.
> +      # So just copy file-after-file

Another option is to use `fatsort`. (Just FYI.)
