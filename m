From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breeze-plymouth: allow usage of custom logo
Date: Wed, 25 Sep 2019 21:36:53 +0000
Message-ID: <69357.rc328351800@nixpkgs.nixlore.dev>
In-Reply-To: <69357.rc328114117@nixpkgs.nixlore.dev>
References: <69357@nixpkgs.nixlore.dev> <69357.rc328114117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69357#discussion_r328351800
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

I think not setting it should result in getting the default value as defined by the package. Consider: since the logo name determines where to look for the logo, if they changed the default name then we would start asking for a non-existent logo.

So I suggest just not setting the flag if the argument is null (and have that be the default).
