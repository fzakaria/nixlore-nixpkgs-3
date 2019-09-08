From: "wldhx" <wldhx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/airsonic: Fix user configuration
Date: Sun, 08 Sep 2019 18:33:30 +0000
Message-ID: <68219.rc322023022@nixpkgs.nixlore.dev>
In-Reply-To: <68219.rc321963359@nixpkgs.nixlore.dev>
References: <68219@nixpkgs.nixlore.dev> <68219.rc321963359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68219#discussion_r322023022
X-GitHub-Login: wldhx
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

Updated.
