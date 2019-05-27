From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to `unbreak` haskellPackages.ip ?
Date: Mon, 27 May 2019 04:54:13 +0000
Message-ID: <62043.c496076940@nixpkgs.nixlore.dev>
In-Reply-To: <62043@nixpkgs.nixlore.dev>
References: <62043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62043#issuecomment-496076940
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the ip.cabal to see that it didn't require `hspec >=2.7` contrary to what the error messages said so I guessed it was due to a test dependency. I disabled the tests for it and it worked.
Before reaching this conclusion, I looked into  nixpkgs-stackage, played with hackage2nix etc.

I've put up a PR to update the hacakge-package without having to clone cabal2nix repo: https://github.com/NixOS/nixpkgs/pull/62105
