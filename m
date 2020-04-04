From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Sat, 04 Apr 2020 22:24:11 +0000
Message-ID: <83896.rc403544014@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.5ace72cd6c0b@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.5ace72cd6c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r403544014
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -6,27 +6,27 @@ let
>    cfg = config.services.nextcloud;
>    fpm = config.services.phpfpm.pools.nextcloud;
>  
> -  phpPackage = pkgs.php73;
> -  phpPackages = pkgs.php73Packages;
> +  phpPackage = pkgs.php74.buildEnv {
> +    exts = pp: with pp; [

```suggestion
    extensions = pp: with pp; [
```
