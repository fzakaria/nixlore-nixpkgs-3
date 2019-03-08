From: "gbaz" <gbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Fri, 08 Mar 2019 18:09:22 +0000
Message-ID: <41340.c471022450@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-471022450
X-GitHub-Login: gbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(note that cabal actually calls hsc2hs with response files when possible: https://github.com/haskell/cabal/issues/3122)

So the error `[..]/bin/hsc2hs: createProcess: runInteractiveProcess: exec: resource exhausted (Argument list too long)` indicates that hsc2hs is getting invoked with a pre 2.4.0.0 version of the Cabal library. However, even with that fixed, hsc2hs itself could still fail on a long arg list, but that message would say something like `[..]/bin/gcc: createProcess: runInteractiveProcess: exec: resource exhausted (Argument list too long)`.
