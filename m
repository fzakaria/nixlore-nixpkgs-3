From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nullmailer: fixes and `remotesFile` option
Date: Thu, 28 Sep 2017 10:01:31 +0000
Message-ID: <29890.rc141576493@nixpkgs.nixlore.dev>
In-Reply-To: <29890.patch.91eb6cf82cc7@nixpkgs.nixlore.dev>
References: <29890@nixpkgs.nixlore.dev> <29890.patch.91eb6cf82cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29890#discussion_r141576493
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
> @@ -173,13 +185,27 @@ with lib;
> [...]
>        systemPackages = [ pkgs.nullmailer ];
>        etc = let
>          getval  = attr: builtins.getAttr attr cfg.config;
>          attrs   = builtins.attrNames cfg.config;
> -        attrs'  = builtins.filter (attr: ! isNull (getval attr)) attrs;
> -      in foldl' (as: attr: as // { "nullmailer/${attr}".text = getval attr; }) {} attrs';
> +        remotesFilter = if cfg.remotesFile != null
> +                        then (attr: attr != "remotes")

The assertion prevents this case already.
