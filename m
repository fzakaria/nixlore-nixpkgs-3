From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] haskell generic-builder: Use strictDeps always, take II
Date: Tue, 17 Jul 2018 14:56:19 +0000
Message-ID: <43498.c405612165@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498#issuecomment-405612165
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti `strictDeps` isn't a kludge. Rather, the *lack* of `strictDeps` is a kludge as I explained here: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405272346 . I don't disagree with computing the closure statically with `closePropagation` (thought that function needs to be fixed to match my changes to the stdenv original), but we still want `strictDeps = true;` here (and everywhere) so that native dependencies of Haskell stuff work more correctly with less duplicated flags.

I agree the thing to do as convince upstream, (and at least @sol has a workaround). I view our overrides, whether in nixpkgs or cabal2nix, as not an essential part of this change, but just as a gift to packages that don't follow the (updated) cabal spec.
