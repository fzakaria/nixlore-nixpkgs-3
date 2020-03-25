From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Wed, 25 Mar 2020 21:11:04 +0000
Message-ID: <82353.rc398171822@nixpkgs.nixlore.dev>
In-Reply-To: <82353.rc398170925@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev> <82353.rc398170925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#discussion_r398171822
X-GitHub-Login: Ma27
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

It will be false unless it's defined in an overlay. If that's the case, an assertion will be thrown. This is done to make sure that no downgrade happens (e.g. Nextcloud 18.x in the overlay, but Nextcloud 17.x selected for `nextcloud.package`). If one wants to ues `pkgs.nextcloud` (from an overlay), `services.nextcloud.package` should be set to `pkgs.nextcloud` explicitly.
