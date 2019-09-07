From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/airsonic: Fix user configuration
Date: Sat, 07 Sep 2019 09:55:51 +0000
Message-ID: <68219.rc321963359@nixpkgs.nixlore.dev>
In-Reply-To: <68219.patch.b88f807e5405@nixpkgs.nixlore.dev>
References: <68219@nixpkgs.nixlore.dev> <68219.patch.b88f807e5405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68219#discussion_r321963359
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -143,11 +143,12 @@ in {
> [...]
>  
> -    users.users.airsonic = {
> -      description = "Airsonic service user";
> -      name = cfg.user;
> -      home = cfg.home;
> -      createHome = true;
> +    users.users = optionalAttrs (cfg.user == "airsonic") {
> +      "airsonic" = {

These quotes are unnecessary.
