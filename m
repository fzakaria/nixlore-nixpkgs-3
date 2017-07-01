From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: check case of multiple keyboard layouts
Date: Sat, 01 Jul 2017 09:37:19 +0000
Message-ID: <26984.rc125159330@nixpkgs.nixlore.dev>
In-Reply-To: <26984.rc125146473@nixpkgs.nixlore.dev>
References: <26984@nixpkgs.nixlore.dev> <26984.rc125146473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26984#discussion_r125159330
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -651,25 +651,33 @@ in
> [...]
> -        touch "$out"
> +      IFS=, read -a layouts <<<'${cfg.layout}'
> +
> +      missing=()
> +      for layout in "''${layouts[@]}" ; do
> +        if ! sed -n -e ':i /^! \(layout\|variant\) *$/ {
> +            :l; n; /^!/bi; s/^ *\([^ ]\+\).*/\1/p; tl
> +           }' "$xkbDir/rules/base.lst" | grep -qxF "$layout"

That would result in it searching the file named by `"$layout"`. But in a similar vein, I should add `-e`.
