From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: port to Meson
Date: Mon, 22 Apr 2019 20:41:29 +0000
Message-ID: <59916.rc277428969@nixpkgs.nixlore.dev>
In-Reply-To: <59916.rc277203122@nixpkgs.nixlore.dev>
References: <59916@nixpkgs.nixlore.dev> <59916.rc277203122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59916#discussion_r277428969
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -63,31 +55,45 @@ in stdenv.mkDerivation rec {
> [...]
> +    # We are replacing the variables in postPatch since substituteAll does not support
> +    # placeholders.
> +    ./fix-docs-build.patch
>    ];
>  
>    buildInputs = [
> -    systemd libuuid polkit ppp libndp curl
> +    systemd libselinux audit libpsl libuuid polkit ppp libndp curl

Yeah that makes sense. I don't know how SELinux works, but does enabling it without support in NixOS cause problems? If not this is fine.
