From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Fri, 04 Aug 2017 15:44:32 +0000
Message-ID: <27923.rc131421251@nixpkgs.nixlore.dev>
In-Reply-To: <27923.patch.641e071be9ef@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev> <27923.patch.641e071be9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#discussion_r131421251
X-GitHub-Login: fpletz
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

Wasn't the plan to build the nixos-small channel for `i686-linux` but maybe remove it as constituents of the tested job?
