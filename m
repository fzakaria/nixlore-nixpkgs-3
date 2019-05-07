From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: add a callStack2nix function
Date: Tue, 07 May 2019 02:37:20 +0000
Message-ID: <61067.c489884371@nixpkgs.nixlore.dev>
In-Reply-To: <61067@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067#issuecomment-489884371
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a lot to dislike about this approach:

- Since `stack2nix` uses the internet, the derivation produced by `callStack2nix` needs to be a fixed-output derivation.  In practice, this is somewhat annoying to work with, for all the reasons that fixed-output derivations are normally annoying to work with.

    It also prevents `callStack2nix` from be used for local development.  However, there are a lot of ways to hack on stack-based project locally (`buildStackProject`, running `stack2nix` locally, `haskell.nix`), so I guess this isn't a deal-breaker.

- IFD.  `callStack2nixPkgSet` uses IFD to import the package set produced by `callStack2nix`.  Using IFD is always somewhat unpleasant.  At least with `callStack2nix`, the derivation will only have to be evaluated once.  After that, the output will live in the nix store, so it will be quick to re-use.

- General complexity of `stack2nix`.  `stack2nix` wasn't originally meant to be run inside of `nix-build`, so it is somewhat hacky getting it to work.  Of course, this work has already been done in this PR, so in the future people should be able to "just use it".

----------------------------------------------------------------------------------

In general, I think that the advantages brought by `callStack2nix` and `callStack2nixPkgSet` out-weigh the disadvantages above. It is _really nice_ to be able to build a stack-based Haskell project with just a few lines of nix code.
