From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable INET_{TCP,UDP,RAW}_DIAG and INET_DIAG_DESTROY
Date: Tue, 24 Sep 2019 21:54:06 +0000
Message-ID: <69388.rc327851091@nixpkgs.nixlore.dev>
In-Reply-To: <69388.rc327847021@nixpkgs.nixlore.dev>
References: <69388@nixpkgs.nixlore.dev> <69388.rc327847021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69388#discussion_r327851091
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -149,6 +149,13 @@ let
> [...]
>        NF_TABLES_BRIDGE            = whenBetween "4.17" "5.3" yes;
> +
> +      # needed for ss
> +      INET_DIAG         = yes;
> +      INET_TCP_DIAG     = module;
> +      INET_UDP_DIAG     = module;
> +      INET_RAW_DIAG     = whenAtLeast "4.14" module;
> +      INET_DIAG_DESTROY = whenAtLeast "4.9" yes;

I don't think there is a performance penalty. I looked at

https://github.com/torvalds/linux/blob/master/net/ipv4/udp_diag.c
https://github.com/torvalds/linux/blob/master/net/ipv4/tcp_diag.c
https://github.com/torvalds/linux/blob/master/net/ipv4/raw_diag.c

and it looks like they just provide additional functions. The init handler doesn't appear to change any network stack behavior.

`INET_DIAG_DESTROY` should be fine too; it is not referenced outside those `_diag` modules.
