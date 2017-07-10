From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: complete remake of postfix service
Date: Mon, 10 Jul 2017 09:19:04 +0000
Message-ID: <27276.rc126371301@nixpkgs.nixlore.dev>
In-Reply-To: <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
References: <27276@nixpkgs.nixlore.dev> <27276.patch.98c2de77333e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27276#discussion_r126371301
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -25,149 +26,275 @@ let
> [...]
> +      };
> +
> +      maxproc = mkOption {
> +        type = types.int;
> +        example = 1;
> +        description = ''
> +          The maximum number of processes to spawn for this service. If the
> +          value is <literal>0</literal> it doesn't have any limit. If

This is an inaccurate statement, because the operating system has maximum limits and there exist physical limits as well due to limited availability of memory. 

You could easily compute a better lower bound than infinity.
