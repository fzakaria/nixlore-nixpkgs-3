From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Sun, 29 Apr 2018 22:49:58 +0000
Message-ID: <39646.c385288097@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-385288097
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve been working on this for the last couple of days. I’ll try to quickly document my findings.

1. `Setup.hs` is potentially meant to run on a different platform (that is, it is a “BuildHost” dependency), so, I think, it is a very good idea to split it into a separate derivation and then take it from `buildHaskellPackages`. Essentially the same is done in #37254, but I don’t see why we can’t do it unconditionally.
2. Initially I tried to simply compile `Setup.hs` using GHC from `buildHaskellPackages` (as it used to be), but I got stuck trying to populate pkgdb. The thing is, I need to put there not only everything from `setupHaskellDepends`, but also their propagated dependencies and there is no easy way to do this. Normally `setup.sh` and its `findInputs` function is responsible for taking transitive dependencies into account, but, well, I didn’t find an easy way to reuse it without creating a separate derivation. So, conceptually, I need a function `Derivation -> Set Derivation` that takes a dependency and returns all its transitive propagated dependencies. I don’t know, maybe @Ericson2314 could help me with this.
3.I personally feel that delegating as much as possible to nix instead of shell is a great idea, so I’d like to have more nix functions that produce shell code. As far as I understand, there is no way to get a list of propagated dependencies, because, well, some builders create them manually by echoing to `nix-support` instead of adding something to propagated inputs. It would be great if I could have this function from point#2 in nix, not in shell.
4. `withPackages` has the code for setting up a compiler environment copy-pasted. I guess I might be able to deduplicate this.
