From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Fri, 14 Jun 2019 00:55:35 +0000
Message-ID: <63103.rc293628003@nixpkgs.nixlore.dev>
In-Reply-To: <63103.rc293624890@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev> <63103.rc293624890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#discussion_r293628003
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
> @@ -87,15 +87,13 @@ in
> [...]
>        description = "Exim mail transfer agent user";
>        uid = config.ids.uids.exim;
>        group = cfg.group;
>      };
>  
> -    users.groups = singleton {
> -      name = cfg.group;
> +    users.groups.${cfg.group} = singleton {

Thank you, fixed.
