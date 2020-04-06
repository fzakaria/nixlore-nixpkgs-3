From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: make all plugins optional
Date: Mon, 06 Apr 2020 07:06:38 +0000
Message-ID: <84433.rc403870497@nixpkgs.nixlore.dev>
In-Reply-To: <84433.rc403855449@nixpkgs.nixlore.dev>
References: <84433@nixpkgs.nixlore.dev> <84433.rc403855449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84433#discussion_r403870497
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -325,16 +318,75 @@ in {
>          '';
>        };
>  
> +      enableFortiSSL = mkOption {

I kinda like that @jtojnar. But the thing here with making them all optional, they're currently all off by default and that's going to break existing setups that might have relied on it. So we'd have to add a default set to `network-manager.packages`, and I guess some sort of `excludedPackages` thing, with all the default plugins in `relatedPackages` so users know which one's are there default.  

I think having the plugins in a list would make sense.
~Should we name it `network-manager.plugins`?~

But if we decide to have an option per plugin, we need to have all the plugins that were in basePackages to be default `true`.
