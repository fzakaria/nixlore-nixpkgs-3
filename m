From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: allow setting timezone via timedatectl
Date: Wed, 26 Jul 2017 07:49:23 +0000
Message-ID: <26608.rc129502338@nixpkgs.nixlore.dev>
In-Reply-To: <26608.patch.6e9d506f5fd4@nixpkgs.nixlore.dev>
References: <26608@nixpkgs.nixlore.dev> <26608.patch.6e9d506f5fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26608#discussion_r129502338
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/timezone.nix b/nixos/modules/config/timezone.nix
> @@ -40,13 +43,14 @@ in
> [...]
> -      };
> -
> -    environment.etc.zoneinfo.source = tzdir;
> +    systemd.services.systemd-timedated.environment = lib.optionalAttrs (config.time.timeZone != null) { NIXOS_STATIC_TIMEZONE = "1"; };
>  
> +    environment.etc = {
> +      zoneinfo.source = tzdir;
> +    } // (if config.time.timeZone == null then {} else

It would be slightly simpler to use [optionalAttrs](https://github.com/NixOS/nixpkgs/blob/5989515b9410f3d557e1aba037325a218f4338f5/lib/attrsets.nix#L321) here.
