From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 10:44:07 +0000
Message-ID: <22586.rc100278231@nixpkgs.nixlore.dev>
In-Reply-To: <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.patch.72c75e795ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100278231
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -177,6 +177,21 @@ let
>        ) cfg.allowedUDPPortRanges
>      }
>  
> +    # Accept packets on the extra allowed host+port combination.
> +    ${concatMapStrings (allowed:
> +      if (allowed.useIPv4 || allowed.usedIPv6) then (

`allowed.useIpv6` not `allowed.usedIpv6`. If you use an enum for the address family you can drop this `if` clause.
