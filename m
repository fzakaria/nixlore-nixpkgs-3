From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Wed, 29 Sep 2021 13:25:14 +0000
Message-ID: <81172.rc718510103@nixpkgs.nixlore.dev>
In-Reply-To: <81172.patch.cf9ac2b544ac@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.patch.cf9ac2b544ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r718510103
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

I still think this should refer to `iptables-compat` instead based on intuition... was the xtables support of nftables tested? what does it even do?
