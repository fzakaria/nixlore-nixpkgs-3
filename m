From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: check case of multiple keyboard layouts
Date: Mon, 03 Jul 2017 05:09:20 +0000
Message-ID: <26984.rc125210421@nixpkgs.nixlore.dev>
In-Reply-To: <26984.rc125146405@nixpkgs.nixlore.dev>
References: <26984@nixpkgs.nixlore.dev> <26984.rc125146405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26984#discussion_r125210421
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -651,25 +651,33 @@ in
> [...]
> -      then
> -        touch "$out"
> +      IFS=, read -a layouts <<<'${cfg.layout}'
> +
> +      missing=()
> +      for layout in "''${layouts[@]}" ; do
> +        if ! sed -n -e ':i /^! \(layout\|variant\) *$/ {
> +            :l; n; /^!/bi; s/^ *\([^ ]\+\).*/\1/p; tl

@0xABAB: Although I think the expression is quite simple (if you know sed), I'm going to add a comment with a description anyway.
