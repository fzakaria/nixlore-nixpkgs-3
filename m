From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use a newer transformers/mtl than the one bundled with GHC
Date: Sat, 23 Jan 2016 10:00:58 +0000
Message-ID: <5649.c174166711@nixpkgs.nixlore.dev>
In-Reply-To: <5649@nixpkgs.nixlore.dev>
References: <5649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5649#issuecomment-174166711
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cabal isn't yet smart enough to express this, but doctest ought to be built with the package set used to build ghc, not the package set for the package being tested. [Imagine a future using it with ghcjsi--we don't want to build a doctest web app.] So there is no need to split `ghc`, just a need to speak of the booting package sets.
