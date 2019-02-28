From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Update recommended nginx settings
Date: Thu, 28 Feb 2019 17:43:49 +0000
Message-ID: <56496.rc261308325@nixpkgs.nixlore.dev>
In-Reply-To: <56496.rc261242707@nixpkgs.nixlore.dev>
References: <56496@nixpkgs.nixlore.dev> <56496.rc261242707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56496#discussion_r261308325
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -360,7 +361,7 @@ in {
>  
>        services.phpfpm = {
>          phpOptions = phpOptionsExtensions;
> -        phpPackage = pkgs.php71;
> +        phpPackage = pkgs.php73;

I agree. I have no idea why `phpPackages` is configurable. Maybe it would be best to just remove the config option.
