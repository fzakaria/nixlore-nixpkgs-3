From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Tue, 17 Jul 2018 14:46:15 +0000
Message-ID: <43498.c405608393@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-405608393
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sol 

The commit you mention has "temporary" in the name https://github.com/commercialhaskell/stack/pull/4132#issuecomment-402847494. For the record, I agree a deprecation cycle would have been prudent, as I argued in https://github.com/haskell/cabal/issues/5412. But if they called the feature "temporary", I'd say that's a pretty clear indication they don't intend it as a first class solution and reserve the right to remove it.

The killer app for explicit tool dependencies is not per-component builds, but cross compilation, as I articulated here https://github.com/commercialhaskell/stack/pull/4132#issuecomment-402847494. I hope this ends up turning stack's policy of no breakage here into a deprecation cycle; they do support GHCJS if not general cross compilation, after all. Your https://github.com/sol/hpack/pull/311 solves the immediate crisis, but potentially causes a lot more unneeded work in the cross case than it does in the native case.
