From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: check case of multiple keyboard layouts
Date: Sat, 01 Jul 2017 09:37:52 +0000
Message-ID: <26984.rc125159341@nixpkgs.nixlore.dev>
In-Reply-To: <26984.rc125146700@nixpkgs.nixlore.dev>
References: <26984@nixpkgs.nixlore.dev> <26984.rc125146700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26984#discussion_r125159341
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -651,25 +651,33 @@ in
> [...]
> +        touch $out
>          exit 0
>        fi
> -
>        cat >&2 <<-EOF
> 
> -      The selected keyboard layout definition does not exist:
> +      The selected keyboard layout definitions do not exist:

There are too many valid values for printing all of them to be useful.
