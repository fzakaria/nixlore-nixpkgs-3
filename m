From: "locdtm" <locdtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: add per-peer routing table option
Date: Mon, 07 Aug 2017 02:20:32 +0000
Message-ID: <27939.rc131562233@nixpkgs.nixlore.dev>
In-Reply-To: <27939.rc131531444@nixpkgs.nixlore.dev>
References: <27939@nixpkgs.nixlore.dev> <27939.rc131531444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27939#discussion_r131562233
X-GitHub-Login: locdtm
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

Right, I forgot about the case where one configures one interface with many peers and wants their routing table entries in one table *that is not `main`*.

Do you think that's going to be a common requirement? It shouldn't be too hard to also introduce a per-interface option that sets a default for the per-peer options.

> This can't happen. Watch what happens when you try:

Okay, this seems to mean that for primary/primary, or even primary/secondary setups, using multiple interfaces is necessary.

I'm fine with this! Basically, you introduced a complication in WireGuard's design to make a pretty common case easier to set up. :)
