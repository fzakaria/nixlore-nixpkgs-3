From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hpuefi-mod: install module through modules_install
Date: Mon, 21 Dec 2026 03:36:18 +0000
Message-ID: <604948.rc4996710288@nixpkgs.nixlore.dev>
In-Reply-To: <604948.patch.ea012aee2d73@nixpkgs.nixlore.dev>
References: <604948@nixpkgs.nixlore.dev> <604948.patch.ea012aee2d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604948#discussion_r4996710288
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hpuefi-mod/default.nix b/pkgs/os-specific/linux/hpuefi-mod/default.nix
> @@ -39,6 +45,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  installFlags = [
> +    "-C"
> +    "${KDIR}/build"
> +    "M=$(PWD)"
> +  ];
> +
> +  postInstall = ''
> +    install -Dm555 $(pwd)/mkdevhpuefi $out//lib/modules/${kernel.modDirVersion}/kernel/drivers/hpuefi

oops, removing `$(pwd)` not sure why I added that.
