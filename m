From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 17 Apr 2019 13:00:29 +0000
Message-ID: <58464.rc276227568@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc276221256@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc276221256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276227568
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
> @@ -13,6 +13,7 @@ with lib;
>        description = "Reconfigure the system from Digital Ocean uesrdata on startup";
>        wantedBy = [ "multi-user.target" ];
>        unitConfig = {
> +        ConditionFileExists=!/etc/nixos/configuration.nix;

Oops. Haven't had my tea yet. Fixed
