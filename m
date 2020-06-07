From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.haskell.compiler.ghc883 is broken (bootstrap with ghc865-binary fails)
Date: Sun, 07 Jun 2020 18:58:15 +0000
Message-ID: <85924.c640263610@nixpkgs.nixlore.dev>
In-Reply-To: <85924@nixpkgs.nixlore.dev>
References: <85924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85924#issuecomment-640263610
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me like this is a bug in the `ncurses-abi-compat` derivation. In particular, the `libtinfo` it exposes has the incorrect soname. This is likely because is isn't `libtinfo` at all; rather, it's simply a symlink to `libncursesw`. In general I don't see how this could work.
