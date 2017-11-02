From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ACME: default to Let's Encrypt's staging CA.
Date: Thu, 02 Nov 2017 08:53:08 +0000
Message-ID: <31122.rc148470522@nixpkgs.nixlore.dev>
In-Reply-To: <31122.patch.4c5b9f442ce9@nixpkgs.nixlore.dev>
References: <31122@nixpkgs.nixlore.dev> <31122.patch.4c5b9f442ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31122#discussion_r148470522
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -139,6 +139,19 @@ in
>          '';
>        };
>  
> +      production = mkOption {
> +        type = types.bool;
> +        default = false;

This at least needs to default to true, we can't just break everyone's LE installs.
