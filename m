From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Sat, 05 Aug 2017 01:42:12 +0000
Message-ID: <27923.rc131511624@nixpkgs.nixlore.dev>
In-Reply-To: <27923.rc131421251@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev> <27923.rc131421251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#discussion_r131511624
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
> @@ -2,7 +2,7 @@
>     the load on Hydra when testing the `stdenv-updates' branch. */
>  
>  { nixpkgs ? { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; }
> -, supportedSystems ? [ "x86_64-linux" "i686-linux" "x86_64-darwin" ]
> +, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" ]

That isn't what I was expecting, but we could. I was expecting nixos-unstable to block on i686 but no -small's, and no wide package tree -- just essentials.
