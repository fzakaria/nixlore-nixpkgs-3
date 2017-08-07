From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: add per-peer routing table option
Date: Mon, 07 Aug 2017 02:59:37 +0000
Message-ID: <27939.rc131565051@nixpkgs.nixlore.dev>
In-Reply-To: <27939.rc131531444@nixpkgs.nixlore.dev>
References: <27939@nixpkgs.nixlore.dev> <27939.rc131531444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27939#discussion_r131565051
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -160,6 +160,14 @@ let
>          interval of 25 seconds; however, most users will not need this.'';
>        };
>  
> +      table = mkOption {
> +        default = "main";
> +        type = types.str;
> +        description = ''The kernel routing table to add this peer's associated

Yes, if you want to do complicated things with routing and secondaries and all sorts of things, you likely want to use the existing routing utilities. The multi-peer feature helps with "server-like" setups.

For this reason maybe you _do_ want to make that table setting per-interface?

If I add a similar config option to wg-quick, I most certainly will make it per-interface. For that reason too maybe it's best to keep everything uniform.
