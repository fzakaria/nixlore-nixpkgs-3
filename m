From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitlbee service: Add option to load libpurple plugins into bitlbee
Date: Sun, 02 Jul 2017 20:11:59 +0000
Message-ID: <27057.rc125191358@nixpkgs.nixlore.dev>
In-Reply-To: <27057.patch.65e38b7c5297@nixpkgs.nixlore.dev>
References: <27057@nixpkgs.nixlore.dev> <27057.patch.65e38b7c5297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27057#discussion_r125191358
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitlbee.nix b/nixos/modules/services/networking/bitlbee.nix
> @@ -25,6 +29,13 @@ let
>      ${cfg.extraDefaults}
>      '';
>  
> +  purple_plugin_path =
> +    builtins.concatStringsSep ":" (

Consider using `concatMapStringsSep`
