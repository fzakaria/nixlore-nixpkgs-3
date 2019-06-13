From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Thu, 13 Jun 2019 21:16:15 +0000
Message-ID: <62113.rc293580282@nixpkgs.nixlore.dev>
In-Reply-To: <62113.rc291410822@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.rc291410822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r293580282
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,102 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "Handle DHCP traffic without binding to the DHCP server port";
> +      };
> +
> +      bootMsg = mkOption {
> +        type = types.nullOr types.string;
> +        default = "";

Looks like this option is never actually used, so I'd vote for just deleting the `mkOption` block.
