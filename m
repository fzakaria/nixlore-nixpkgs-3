From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Wed, 11 Mar 2020 23:43:30 +0000
Message-ID: <82353.rc391331105@nixpkgs.nixlore.dev>
In-Reply-To: <82353.rc391327980@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev> <82353.rc391327980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#discussion_r391331105
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/intermediate.nix b/pkgs/servers/nextcloud/intermediate.nix
> @@ -0,0 +1,25 @@
> +{ nextcloud, fetchurl }:
> +
> +let
> +  override = nextcloud.overrideAttrs (old: rec {
> +    version = "17.0.2";

Good point.
cc @ryantm in case this is getting merged, could you please blacklist this package for r-ryantm?
