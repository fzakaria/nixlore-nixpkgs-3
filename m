From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable INET_{TCP,UDP,RAW}_DIAG and INET_DIAG_DESTROY
Date: Wed, 25 Sep 2019 06:44:40 +0000
Message-ID: <69388.rc327954553@nixpkgs.nixlore.dev>
In-Reply-To: <69388.rc327847021@nixpkgs.nixlore.dev>
References: <69388@nixpkgs.nixlore.dev> <69388.rc327847021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69388#discussion_r327954553
X-GitHub-Login: Mic92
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

@grahamc it only extends the netlink API of the kernel. Looks fine to me.
