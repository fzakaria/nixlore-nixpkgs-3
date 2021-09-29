From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Wed, 29 Sep 2021 14:29:45 +0000
Message-ID: <81172.rc718578869@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc718510103@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc718510103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r718578869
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

`withXtables = false` https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-592500459
`withXtables = true` https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-592927273
You should consult upstream for what exactly it does. This is enabled on Arch, I don't see why we shouldn't.
`iptables-nftables-compat` is an alias and probably should go away.
