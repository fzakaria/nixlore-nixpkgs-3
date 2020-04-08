From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:57:29 +0000
Message-ID: <84122.rc405229855@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405229855
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -192,21 +189,21 @@ in
> [...]
> +                    truncate --size "${toString sw.size}M" "${sw.device}"
>                    fi
> -                ''}
> +                  chmod 0600 ${sw.device}
> +                  ${optionalString (!sw.randomEncryption.enable) "mkswap ${sw.realDevice}"}
> +                fi
> +              ''}
>                  ${optionalString sw.randomEncryption.enable ''

Should be indented
