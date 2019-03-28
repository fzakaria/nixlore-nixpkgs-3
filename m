From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: deduplicate installed firewall rules
Date: Thu, 28 Mar 2019 17:05:07 +0000
Message-ID: <58167.rc270106547@nixpkgs.nixlore.dev>
In-Reply-To: <58167.patch.faf4c1f5dead@nixpkgs.nixlore.dev>
References: <58167@nixpkgs.nixlore.dev> <58167.patch.faf4c1f5dead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58167#discussion_r270106547
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -38,6 +38,10 @@ let
>  
>    cfg = config.networking.firewall;
>  
> +  uniqueListOf = type: let
> +    elemType = types.listOf type;
> +  in elemType // { merge = loc: defs: unique (elemType.merge loc defs); };

Does `uniq (listOf ...)` not work?
