From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: deduplicate installed firewall rules
Date: Sat, 23 Mar 2019 08:42:26 +0000
Message-ID: <58167.rc268387280@nixpkgs.nixlore.dev>
In-Reply-To: <58167.patch.faf4c1f5dead@nixpkgs.nixlore.dev>
References: <58167@nixpkgs.nixlore.dev> <58167.patch.faf4c1f5dead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58167#discussion_r268387280
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -263,29 +263,29 @@ let
>  
>    commonOptions = {
>      allowedTCPPorts = mkOption {
> -      type = types.listOf types.int;
> +      type = types.uniq (types.listOf types.int);

Perhaps these should be `uniq (listOf port)` (and a `with types;` somewhere earlier)
