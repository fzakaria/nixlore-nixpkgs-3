From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Sat, 16 May 2015 16:31:58 +0000
Message-ID: <7792.c102648724@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-102648724
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, revert d42d643 and try compiling haskell.packages.ghc784.conduit-extra. On my Linux/x86_64 machine, that build always fails

Ah, I did not know about this. I don't mean to say that 7.8.4 had no issues when parallel builds weren't enabled but I did not know about any actual cases.

> From my point of view, GHC 7.10.x has been more stable than 7.8.x so far.

Sure thing though I wonder if that's because you build the Haskell package set yourself as nixpkgs moves so you end up with consistent env that you then use. Most people are probably going to end up mixing official hydra, local builds and maybe your Hydra too. If you say we should stick with 7.10.1 for now then I trust your decision.

Ideally someone steps up to help on Trac 4012 and we have more reliable 7.10.2 of course. SPJ seems to have some idea of what may be going on here so if someone wants to attempt this, just leave a comment on that Trac ticket. I may have time myself in about a week and already suggested that the ticket should probably be a blocker for 7.10.2.
