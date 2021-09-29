From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Wed, 29 Sep 2021 15:29:21 +0000
Message-ID: <81172.rc718638437@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc718510103@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc718510103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r718638437
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
> @@ -4,7 +4,7 @@
>  , gmp, jansson, readline
>  , withDebugSymbols ? false
>  , withPython ? false , python3
> -, withXtables ? false , iptables
> +, withXtables ? true , iptables

> it doesn't make sense to link that against the iptables-based-on-nft variant.

I doubt it matters, and I don't want two `iptables` packages in system closure. You should ask upstream if it makes sense or not. I don't really care, as long as it works as expected (and it does, see https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-592927273).
Do you think Arch and Debian compile nft-compatible AND legacy variants of `iptables` package just to enable this option?
