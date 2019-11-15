From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of pandoc-placetable fails
Date: Fri, 15 Nov 2019 20:39:57 +0000
Message-ID: <73392.c554519897@nixpkgs.nixlore.dev>
In-Reply-To: <73392@nixpkgs.nixlore.dev>
References: <73392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73392#issuecomment-554519897
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately `cabal2nix` is not smart enough to pick this up.

`cabal2nix` should have been smart enough, but wasn't due to a strange design decision in `Cabal`. I've pushed a fix in https://github.com/NixOS/cabal2nix/commit/650d5300c6bb5632bbab6fcb2d939fb476e469c5 and re-generated the package set with that version. I believe that the package should compile fine now, but couldn't actually test it because the current `master` branch has no binaries for `ghc` right now and thus compiling `pandoc-placetable` would take a looong time.
