From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Sat, 08 Jul 2017 19:59:26 +0000
Message-ID: <27105.rc126289015@nixpkgs.nixlore.dev>
In-Reply-To: <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r126289015
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -188,11 +211,25 @@ in
> [...]
>          # /etc/hosts: Hostname-to-IP mappings.
>          "hosts".text =
> +          let oneToString = set : ip : ip + " " + concatStringsSep " " ( getAttr ip set );
> +              allToString = set : concatStringsSep "\n" ( map ( oneToString set ) ( builtins.attrNames set ));
> +              userLocalHosts =
> +                if builtins.hasAttr "127.0.0.1" cfg.hosts
> +                then concatStringsSep " " ( filter (x : x != "localhost" ) ( getAttr "127.0.0.1" cfg.hosts))
> +                else "";

can be also shortened with `optionalString`.
