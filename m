From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Sat, 08 Jul 2017 19:55:46 +0000
Message-ID: <27105.rc126288953@nixpkgs.nixlore.dev>
In-Reply-To: <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r126288953
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -188,11 +211,25 @@ in
> [...]
> +                then concatStringsSep " " ( filter (x : x != "localhost" ) ( getAttr "127.0.0.1" cfg.hosts))
> +                else "";
> +              userLocalHosts6 =
> +                if builtins.hasAttr "::1" cfg.hosts
> +                then concatStringsSep " " ( filter (x : x != "localhost" ) ( getAttr "::1" cfg.hosts))
> +                else "";
> +              otherHosts = allToString ( removeAttrs cfg.hosts [ "127.0.0.1" "::1" ]);
> +              maybeFQDN = if cfg.fqdn == null then "" else cfq.fqdn;

we have `lib.optionalString` for this.
