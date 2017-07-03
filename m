From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: check case of multiple keyboard layouts
Date: Mon, 03 Jul 2017 05:07:45 +0000
Message-ID: <26984.rc125210307@nixpkgs.nixlore.dev>
In-Reply-To: <26984.patch.00d328be1327@nixpkgs.nixlore.dev>
References: <26984@nixpkgs.nixlore.dev> <26984.patch.00d328be1327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26984#discussion_r125210307
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -651,22 +651,31 @@ in
> [...]
>        inherit (cfg) layout xkbDir;
>      } ''
> -      if sed -n -e ':i /^! \(layout\|variant\) *$/ {
> -          :l; n; /^!/bi; s/^ *\([^ ]\+\).*/\1/p; tl
> -         }' "$xkbDir/rules/base.lst" | grep -qxF "$layout"
> -      then
> -        touch "$out"
> +      IFS=, read -a layouts <<<'${cfg.layout}'

This is not well escaped, because if the `layout` option contains a single quote you can inject arbitrary shell commands, like let's say `layout = "' || exit 0`. In this case it's better to use `$layout` here, because we already have that in the builder environment.
