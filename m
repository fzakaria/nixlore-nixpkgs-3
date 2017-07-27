From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error using ghc821 in nix shell
Date: Thu, 27 Jul 2017 00:20:56 +0000
Message-ID: <27652.c318220711@nixpkgs.nixlore.dev>
In-Reply-To: <27652@nixpkgs.nixlore.dev>
References: <27652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27652#issuecomment-318220711
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked. $pkg is an undefined bash variable so it expands to 

```
nix-shell -I "nixpkgs=" -p haskell.packages.ghc821.ghc --show-trace
```
which works if I am in the `~/p/nixpkgs` directory.

I still don't understand why certain versions of GHC are working and others are not, maybe it has to do with what version of nixpkgs I'm actually referencing by mistake.
