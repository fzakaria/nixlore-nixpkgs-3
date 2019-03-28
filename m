From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: deduplicate installed firewall rules
Date: Thu, 28 Mar 2019 18:22:21 +0000
Message-ID: <58167.rc270140235@nixpkgs.nixlore.dev>
In-Reply-To: <58167.rc270106547@nixpkgs.nixlore.dev>
References: <58167@nixpkgs.nixlore.dev> <58167.rc270106547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58167#discussion_r270140235
X-GitHub-Login: andir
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

`uniq` ensures that there is only one >location< in the entire configuration that sets the option. It does not enforce unique elements in the list.
