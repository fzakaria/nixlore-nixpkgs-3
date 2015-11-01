From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.10.3 (and later) don't compile on NixOS
Date: Sun, 01 Nov 2015 12:44:13 +0000
Message-ID: <10752.c152823289@nixpkgs.nixlore.dev>
In-Reply-To: <10752@nixpkgs.nixlore.dev>
References: <10752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10752#issuecomment-152823289
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a local checkout of the repository, then you can enter a build environment (`nix-shell -A haskell.packages.ghcHEAD.ghc`) and compile in there manually. Those builds would be incremental.

From the looks of it, it appears to me that GHC tries to link `-lrt` without `-pthread`, which fails. But I haven't investigated it much either.
