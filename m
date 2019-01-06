From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: build each package single-threaded
Date: Sun, 06 Jan 2019 01:07:56 +0000
Message-ID: <53390.rc245493132@nixpkgs.nixlore.dev>
In-Reply-To: <53390.rc245267239@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev> <53390.rc245267239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390#discussion_r245493132
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -130,7 +130,7 @@ let
>          echo "$d" | grep -q "\(/_\|examples\|Godeps\)" && return 0
>          [ -n "$excludedPackages" ] && echo "$d" | grep -q "$excludedPackages" && return 0
>          local OUT
> -        if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" -v $d 2>&1)"; then
> +        if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" -v -p 1 $d 2>&1)"; then

@Mic92 - I pushed a commit that removes the parallel `xargs` in favor of passing `$NIX_BUILD_CORES` through to the compiler. Thoughts? If the new approach looks good, I can squash the commits together.
