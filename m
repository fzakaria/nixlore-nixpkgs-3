From: "RyanGlScott" <RyanGlScott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker errors in haskell.packages.ghc7103.generic-deriving
Date: Tue, 26 Jul 2016 20:21:05 +0000
Message-ID: <15916.c235392382@nixpkgs.nixlore.dev>
In-Reply-To: <15916@nixpkgs.nixlore.dev>
References: <15916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15916#issuecomment-235392382
X-GitHub-Login: RyanGlScott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ack! I did indeed rename `Pre49` to `Pre4'9` (to better signify my intention that this is pre-`base-4.9`, and not some silly misinterpretation like `base-49`). Sadly, that seems to confuse `ld` (curiously, not my 2.25.1 `binutils` version...)

I'm not sure if this is a GHC bug, an `ld` bug, or something else. In any case, I'd be happy to rename `Pre4'9` to something else to alleviate pain. I wonder how easy this bug is to reproduce without Nix?
