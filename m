From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.reactive-banana-wx fails to build
Date: Thu, 18 Oct 2018 23:10:15 +0000
Message-ID: <47585.c431193770@nixpkgs.nixlore.dev>
In-Reply-To: <47585@nixpkgs.nixlore.dev>
References: <47585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47585#issuecomment-431193770
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix this up, but it seems like all the wx libraries are pretty unmaintained and broken. `wxc`, for instance, can't build with Cabal >= 2.0, and Cabal < 2.0 [can't build with base >= 4.11](https://github.com/haskell/cabal/issues/5626). So there is seemingly no way at all to build `wxc` with GHC >= 8.4 until it gets fixed.

https://sourceforge.net/p/wxhaskell/bugs/112/
