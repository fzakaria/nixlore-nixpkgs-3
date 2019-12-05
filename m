From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.11.5 -> 1.11.6
Date: Thu, 05 Dec 2019 10:43:46 +0000
Message-ID: <75009.rc354232340@nixpkgs.nixlore.dev>
In-Reply-To: <75009.rc354155012@nixpkgs.nixlore.dev>
References: <75009@nixpkgs.nixlore.dev> <75009.rc354155012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75009#discussion_r354232340
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
> @@ -4,23 +4,29 @@
> [...]
> +  # Disable module-mode, because Go 1.13 automatically enables it if there is
> +  # go.mod file. Remove after https://github.com/NixOS/nixpkgs/pull/73380
> +  GO111MODULE = "off";
> +
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ gpgme libgpgerror lvm2 btrfs-progs ostree libselinux libseccomp ];
>  
> +  patches = [ ./disable-go-module-mode.patch ];

I'd prefer keep using `buildGoPackage` while possible, because `buildGoModule` abuses fixed-output derivations which may not be preferable https://github.com/NixOS/nix/issues/2270
