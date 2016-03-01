From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add MAINTAINERS file + associated policy / tools
Date: Tue, 01 Mar 2016 23:28:24 +0000
Message-ID: <13602.c190963170@nixpkgs.nixlore.dev>
In-Reply-To: <13602@nixpkgs.nixlore.dev>
References: <13602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13602#issuecomment-190963170
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman
Won't the hierarchical `MAINT.md` method have issues with e.g. `pkgs/top-level/haskell-packages.nix` being delegated to the appropriate maintainers? Additionally, you end up with two `MAINT.md` files for a logical subtree in the case of the gnome3 subtree or similar ones which simultaneously have files in `nixos/modules` and in `pkgs`.

Re: the compilers category, it might be a useful designation for packages which are known to gate many other packages and whose build failure should be taken more seriously when cutting releases.

The overall oddity of the `MAINT.md` approach seems to be that it expects the directory structure of `nixpkgs` to match the maintenance structure. I suppose this is possible, but it's not immediately clear to me that this is ideal.

I agree that having the description of the subtree procedures sounds useful, as does not having everything in one monster file, just trying to note some potential complications to address beforehand.

P.S.: I'm mostly a user, not a bigshot maintainer, so these are just my two cents, sorry if I'm bothering you folks.
