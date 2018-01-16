From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haddock API (as dep of GHCJS) fails to build on unstable channel
Date: Tue, 16 Jan 2018 04:40:04 +0000
Message-ID: <33815.c357852006@nixpkgs.nixlore.dev>
In-Reply-To: <33815@nixpkgs.nixlore.dev>
References: <33815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33815#issuecomment-357852006
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue with `ghc821`, which is a binary distribution of GHC meant for bootstrapping. Many packages fail to build with the same error message because this GHC fails to link with `ncurses` properly. `ghc822` does not have this problem.

As far as GHCJS goes, you can't even build it with `ghc822` or `ghc802` due to some odd requirements on cabal. It needs to be built with `Cabal-1.24.*` (and probably with `ghc-8.0.2`?), but it needs on the path a `cabal-install-2.0.*`.
