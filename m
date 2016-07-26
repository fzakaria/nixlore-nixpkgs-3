From: "RyanGlScott" <RyanGlScott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker errors in haskell.packages.ghc7103.generic-deriving
Date: Tue, 26 Jul 2016 20:44:04 +0000
Message-ID: <15916.c235399228@nixpkgs.nixlore.dev>
In-Reply-To: <15916@nixpkgs.nixlore.dev>
References: <15916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15916#issuecomment-235399228
X-GitHub-Login: RyanGlScott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it's probably a `Cabal` bug, since removing the `--enable-split-objs` options fixes the issue on both versions of `ld` that I've tried. I've opened https://github.com/haskell/cabal/issues/3631.
