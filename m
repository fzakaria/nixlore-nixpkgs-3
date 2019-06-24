From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable cross compilation on buildGoPackage
Date: Mon, 24 Jun 2019 03:41:44 +0000
Message-ID: <63603.rc296543677@nixpkgs.nixlore.dev>
In-Reply-To: <63603.rc296177638@nixpkgs.nixlore.dev>
References: <63603@nixpkgs.nixlore.dev> <63603.rc296177638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63603#discussion_r296543677
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-packages/generic/default.nix b/pkgs/development/go-packages/generic/default.nix
> @@ -130,7 +137,7 @@ let
>          echo "$d" | grep -q "\(/_\|examples\|Godeps\)" && return 0
>          [ -n "$excludedPackages" ] && echo "$d" | grep -q "$excludedPackages" && return 0
>          local OUT
> -        if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" -v -p $NIX_BUILD_CORES $d 2>&1)"; then
> +        if ! OUT="$(CC=$CC_FOR_TARGET CXX=$CXX_FOR_TARGET go $cmd $buildFlags "''${buildFlagsArray[@]}" -v -p $NIX_BUILD_CORES $d 2>&1)"; then

True. I will add checking for this corner case.
