From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-haskell-builder: Overridden Cabal package to be used by Setup.hs is ignored
Date: Wed, 25 Jul 2018 00:28:41 +0000
Message-ID: <43849.c407594199@nixpkgs.nixlore.dev>
In-Reply-To: <43849@nixpkgs.nixlore.dev>
References: <43849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43849#issuecomment-407594199
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is pretty similar to #42069, but, I think, in this specific case there is really nothing that could help. Overriding a dependency version for a single Haskell package is pretty much impossible in the current implementation of Haskell infra, what you should do is override it globally in your entire package set.

The reason is simply that all transitive dependencies get unconditionally propagated into the pkgdb, so, e.g. if you are trying to override some package with an older version and one of your dependencies depends on a more recent version, you’ll end up having two config files for the same package in your pkgdb and the newer version will always win.

Dependency propagation logic should really be Haskell-specific instead of relying on default `setup.sh` and it should take into account the fact that our dependencies can depend on the same package that we depend on and put only one config file in pkgdb, the one we asked for.
