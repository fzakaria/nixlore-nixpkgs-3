From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Wed, 25 Mar 2020 21:09:21 +0000
Message-ID: <82353.rc398170925@nixpkgs.nixlore.dev>
In-Reply-To: <82353.patch.702f645aa8de@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev> <82353.patch.702f645aa8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#discussion_r398170925
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -309,10 +316,31 @@ in {
> [...]
> +
> +          Please deploy this to your server and wait until the migration is finished. After
> +          that you can deploy to the latest Nextcloud version available.
> +        '');
> +
> +      services.nextcloud.package = with pkgs;
> +        mkDefault (
> +          if pkgs ? nextcloud

`pkgs ? nextcloud` will always be false because it's removed.  Should this be `cfg.package`?
