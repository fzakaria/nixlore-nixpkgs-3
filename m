From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: on darwin, use libiconv
Date: Fri, 16 Nov 2018 07:54:57 +0000
Message-ID: <35429.c439310970@nixpkgs.nixlore.dev>
In-Reply-To: <35429@nixpkgs.nixlore.dev>
References: <35429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35429#issuecomment-439310970
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: `{DY,}LD_LIBRARY_PATH`, I have since learned that Racket has internal variables that the module loader looks at, and that these environment variables don't help.

Full Racket doesn't build on darwin even with libiconv (the fix in this PR), but at least it would help us remove our local patch in [racket2nix](/fractalide/racket2nix).

With racket2nix on darwin today, with this fix, we can build racket-minimal plus the drracket package and all its dependencies, and run drracket with a whole bunch of caveats. It's not ready to replace full racket yet.

The next step to make full racket and drracket work on Nix darwin would be to get the racket derivation a `config.rktd` with the `lib-search-dirs` setting, like we do for our racket packages:

https://github.com/fractalide/racket2nix/blob/f3a7d10f35d960dfa43f679205b394bb4f9d2c7e/nix/racket2nix.rkt#L161
