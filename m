From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Wed, 29 Sep 2021 15:17:50 +0000
Message-ID: <81172.rc718627326@nixpkgs.nixlore.dev>
In-Reply-To: <81172.rc718510103@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev> <81172.rc718510103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#discussion_r718627326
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

http://git.netfilter.org/nftables/tree/configure.ac#n94

```
AC_ARG_WITH([xtables], [AS_HELP_STRING([--with-xtables],
            [Use libxtables for iptables interaction])],
	    [], [with_xtables=no])
AS_IF([test "x$with_xtables" != xno], [
PKG_CHECK_MODULES([XTABLES], [xtables >= 1.6.1])
AC_DEFINE([HAVE_LIBXTABLES], [1], [0])
])
AM_CONDITIONAL([BUILD_XTABLES], [test "x$with_xtables" = xyes])
```
it doesn't make sense to link that against the iptables-based-on-nft variant.
