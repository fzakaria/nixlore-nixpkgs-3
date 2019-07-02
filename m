From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Tue, 02 Jul 2019 14:35:49 +0000
Message-ID: <64112.rc299516122@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299479935@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299479935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299516122
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -118,36 +118,78 @@ in {
> [...]
> +          '';
> +        };
>        };
>  
>        deluge.web = {
>          enable = mkEnableOption "Deluge Web daemon";
> +
> +        user = mkOption {

I'd rather keep the option set limited to what people actually need. If a big need for these options arises at a later time we can still add them.
