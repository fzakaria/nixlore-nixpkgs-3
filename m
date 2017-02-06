From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build profiling libraries in 'haskellPackages' by default?
Date: Mon, 06 Feb 2017 17:48:56 +0000
Message-ID: <22340.c277758244@nixpkgs.nixlore.dev>
In-Reply-To: <22340@nixpkgs.nixlore.dev>
References: <22340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22340#issuecomment-277758244
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, besides setting `enableLibraryProfiling` and `enableExecutableProfiling` to true, we are adding this to our `configureFlags`:

Your own packages `configureFlags`, or over the entire package set? If it's the latter, I really wouldn't want that in `nixpkgs`! Almost everything on Hackage should have no profiling information added unless a flag is turned on. The fact that some packages unilaterally export `ghc-prof-options` is a bug of those packages - it just poisons profiling information. But if it's just your own stuff, then of course that makes sense (though I'd still suggest using `ghc-prof-options` in your cabal files, and protecting it with a flag).
