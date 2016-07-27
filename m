From: "RyanGlScott" <RyanGlScott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker errors in haskell.packages.ghc7103.generic-deriving
Date: Wed, 27 Jul 2016 13:18:22 +0000
Message-ID: <15916.c235581830@nixpkgs.nixlore.dev>
In-Reply-To: <15916@nixpkgs.nixlore.dev>
References: <15916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15916#issuecomment-235581830
X-GitHub-Login: RyanGlScott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linker issue, as it turns out, was fixed in GHC 8.0 with the resolution of GHC Trac [#11063](https://ghc.haskell.org/trac/ghc/ticket/11063). The fix was simply to quote file paths before passing them to the linker, funny enough.
