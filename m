From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Wed, 29 Sep 2021 17:26:02 +0000
Message-ID: <81172.rc718735789@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc718510103@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc718510103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r718735789
X-GitHub-Login: fogti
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

ok, I finally looked into the iptables source code, `libxtables` seems to be completely independent of the ´nftables´ support, that seems to be everything that matters here, concern resolved.
