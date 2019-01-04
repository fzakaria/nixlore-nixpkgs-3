From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: build each package single-threaded
Date: Fri, 04 Jan 2019 14:15:48 +0000
Message-ID: <53390.c451454854@nixpkgs.nixlore.dev>
In-Reply-To: <53390@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390#issuecomment-451454854
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can do that too! I would prefer to get the opinion of someone who knows
why we did it this way in the first place, but also happy to just remove
the `xargs` in favor of a `-p $NIX_BUILD_CORES` flag

On Fri, Jan 4, 2019 at 2:53 AM Jörg Thalheim <notifications@github.com>
wrote:

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In pkgs/development/go-modules/generic/default.nix
> <https://github.com/NixOS/nixpkgs/pull/53390#discussion_r245267239>:
>
> > @@ -130,7 +130,7 @@ let
>          echo "$d" | grep -q "\(/_\|examples\|Godeps\)" && return 0
>          [ -n "$excludedPackages" ] && echo "$d" | grep -q "$excludedPackages" && return 0
>          local OUT
> -        if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" -v $d 2>&1)"; then
> +        if ! OUT="$(go $cmd $buildFlags "''${buildFlagsArray[@]}" -v -p 1 $d 2>&1)"; then
>
> mhm. Would it be better to just remove the parallel xargs?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/53390#pullrequestreview-189327778>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABB3hYVt9WZd-DCAsU9ZOTFk7KpEAR1uks5u_zLBgaJpZM4ZpT7d>
> .
>
