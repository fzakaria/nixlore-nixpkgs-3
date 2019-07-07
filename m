From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow NetworkManager and wireless together
Date: Sun, 07 Jul 2019 20:17:51 +0000
Message-ID: <64364.rc300883501@nixpkgs.nixlore.dev>
In-Reply-To: <64364.rc300865878@nixpkgs.nixlore.dev>
References: <64364@nixpkgs.nixlore.dev> <64364.rc300865878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64364#discussion_r300883501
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

I'm not exactly sure about the semantics of `internal`.
Actually I think I want it to be just a variable.
Is internal like a config option that the user cannot set themself, just the module?
Yeah okay, not calling it supplicant makes sense.
