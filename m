From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-haskell-builder: Overridden Cabal package to be used by Setup.hs is ignored
Date: Fri, 20 Jul 2018 14:20:38 +0000
Message-ID: <43849.c406615173@nixpkgs.nixlore.dev>
In-Reply-To: <43849@nixpkgs.nixlore.dev>
References: <43849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43849#issuecomment-406615173
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how the generic builder could detect this case. The problem is that you have both versions of Cabal in scope, so Cabal is free to choose which version of the library it's going to use. The outcome is not what you intended it to be, but it's a perfectly legitimate outcome according to the rules. First of all, you really need to use `overrideScope` in a case such as this one to make sure the override applies to all build inputs of  `hsyslog`, too. This would probably fix the issue already because then Cabal would consistently choose the Cabal library with the newer version string. (I trust your `Cabal_patched` build has a version that's higher than the default 2.2.0.1, right?)

If you want to be absolutely sure, then you could probably pass an appropriate [`-hide-package`](https://downloads.haskell.org/~ghc/latest/docs/html/users_guide/flags.html#ghc-flag--hide-package%20%E2%9F%A8pkg%E2%9F%A9) flag to `ghc` in `configureFlags` to make sure the bullt-in version isn't visible.

Alternatively, passing `--constraint="Cabal >2.3"` (or something along those lines) in the configure stage would get the job done, too.

P.S.: Instead of

    if old ? setupHaskellDepends then old.setupHaskellDepends else []

it's easier to write:

    old.setupHaskellDepends or []
