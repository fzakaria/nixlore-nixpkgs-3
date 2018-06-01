From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Fri, 01 Jun 2018 13:52:02 +0000
Message-ID: <41340.c393887066@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-393887066
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found there's another part to it (https://github.com/haskell/cabal/pull/5356#issuecomment-393880674):

Independet of *Haskell* depencencies, for *system* dependencies (so, stuff that makes it in via no-Haskell-package-`buildInputs`), Cabal adds a duplicated `-L` flag for each `executable`, `test-suite` and `benchmark` in the `.cabal` file.

My case has 11 of those, so that also contributes to some blow-up.
