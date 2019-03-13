From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: fix #49089 by adding libraries files
Date: Wed, 13 Mar 2019 18:22:04 +0000
Message-ID: <57452.c472546688@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452#issuecomment-472546688
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I finally used the `callPackage`'s argument to enable libraries or 3D files, and used a similar mechanism to what `symlinkJoin` does but only for getting the libraries files in the derivation's output (with symlinks). The main KiCad package is not symlinked anymore, which fixes the issue `/share`-look up issue.

The 3 top-levels packages are now:
- `kicad`
- `kicad-without-libs`
- `kicad-with-3d`

Note: interested people can diff between master and dd60fbb, as this commit mostly reverts changed I have done earlier.

I added the libraries license.
I tested the all binaries in `/bin`. They work except for the `*.kiface` files, which are actually shared object (they should not end here…)
