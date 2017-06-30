From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: check case of multiple keyboard layouts
Date: Fri, 30 Jun 2017 23:28:43 +0000
Message-ID: <26984.rc125146405@nixpkgs.nixlore.dev>
In-Reply-To: <26984.patch.00d328be1327@nixpkgs.nixlore.dev>
References: <26984@nixpkgs.nixlore.dev> <26984.patch.00d328be1327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26984#discussion_r125146405
X-GitHub-Login: 0xABAB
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

Holy Batman for your sed invocation. I doubt many people would be able to read that without consulting a manual.
