From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow NetworkManager and wireless together
Date: Tue, 09 Jul 2019 09:07:17 +0000
Message-ID: <64364.rc301477009@nixpkgs.nixlore.dev>
In-Reply-To: <64364.rc300865878@nixpkgs.nixlore.dev>
References: <64364@nixpkgs.nixlore.dev> <64364.rc300865878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64364#discussion_r301477009
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -173,13 +173,24 @@ in {
>          '';
>        };
>  
> +      withSupplicant = mkOption {
> +        internal = true;

I switched to a variable with the name `delegateWireless`.
