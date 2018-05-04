From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Fri, 04 May 2018 18:54:49 +0000
Message-ID: <39646.c386699937@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-386699937
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Hmm, but separate derivations won’t solve the debug cycles issue either. The issue here is that all of the library gets rebuilt each time, not just the modules that changed, and I can’t see how separate derivations improve this.

I think one way of getting what you want would be to rewrite the builder to use `cabal-install` and structure it in such a way that its build phase can be easily reused for building the project in current directory (impurely). Then have a tool that converts `.cabal` files into derivations on the fly on each invocation and runs the build phase (and `cabal-install` will make sure to rebuild only the changed part).
