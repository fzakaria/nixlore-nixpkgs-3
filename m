From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Fri, 06 Sep 2019 10:36:45 +0000
Message-ID: <68147.rc321676509@nixpkgs.nixlore.dev>
In-Reply-To: <68147.rc321523136@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev> <68147.rc321523136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#discussion_r321676509
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -177,7 +179,7 @@ in {
>        basePackages = mkOption {
>          type = types.attrsOf types.package;
>          default = { inherit (pkgs)
> -                            networkmanager modemmanager wpa_supplicant crda

Hm, why were so many places re-setting the basePackages? Just trying to understand why/what the change is...
