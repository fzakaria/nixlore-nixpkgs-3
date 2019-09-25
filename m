From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breeze-plymouth: allow usage of custom logo
Date: Wed, 25 Sep 2019 13:14:38 +0000
Message-ID: <69357.rc328114117@nixpkgs.nixlore.dev>
In-Reply-To: <69357.patch.001b42db7f18@nixpkgs.nixlore.dev>
References: <69357@nixpkgs.nixlore.dev> <69357.patch.001b42db7f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69357#discussion_r328114117
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/breeze-plymouth/default.nix b/pkgs/desktops/plasma-5/breeze-plymouth/default.nix
> @@ -8,37 +8,41 @@
> [...]
>    patches = copyPathsToStore (lib.readPathsFromFile ./. ./series);
> -  cmakeFlags = lib.optionals nixosBranding [
> -    "-DDISTRO_NAME=${nixosName}"
> -    "-DDISTRO_VERSION=${nixosVersion}"
> +  cmakeFlags = [
> +    "-DDISTRO_NAME=${osName}"
> +    "-DDISTRO_VERSION=${osVersion}"
>      "-DDISTRO_LOGO=${logoName}"

We shouldn't set `DISTRO_LOGO` if we aren't providing our own - at the moment it will unconditionally get set to `nixos`, whereas leaving it unset will use the default (i.e. `plasma`, which is also shipped).
