From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sun, 10 Aug 2025 19:24:17 +0000
Message-ID: <61575.c3172842689@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3172842689
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.haskell.org/ghc/ghc/-/issues/12218 is related to the GHC/TH part of this issue. The idea is that you can avoid having to load dynamic/static C libraries at TH splice time by creating an iserv executable with them already linked in. 
https://gitlab.haskell.org/ghc/ghc/-/issues/24731 has been some recent movement in this direction. This line of work is on the critical path for getting reinstallable base working nicely so it's quite likely to be picked up soon.
