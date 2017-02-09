From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 15:56:08 +0000
Message-ID: <22586.rc100338578@nixpkgs.nixlore.dev>
In-Reply-To: <22586.rc100328753@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.rc100328753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100338578
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -177,6 +177,23 @@ let
> [...]
>      }
>  
> +    # Accept packets on the extra allowed host+port combination.
> +    ${concatMapStrings (allowed:
> +        concatMapStrings (addressFamily:
> +        concatMapStrings (protocol:
> +          (if addressFamily == "IPv4" then "iptables -A nixos-fw "
> +           else "ip6tables -A nixos-fw ")

This is indeed a good point. I'm changing it.
