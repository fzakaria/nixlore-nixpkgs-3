From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell cassava package not loading in nix-shell
Date: Sat, 08 Feb 2020 02:05:18 +0000
Message-ID: <79283.c583690157@nixpkgs.nixlore.dev>
In-Reply-To: <79283@nixpkgs.nixlore.dev>
References: <79283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79283#issuecomment-583690157
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codygman 

> is it considered a bug

It is not considered a bug, because it is explicitly how the haskell package infrastructure was designed to work.

However, I agree that being able to do something like `nix-shell -p ghc -p haskellPackages.cassava --run ghci` would be convenient.  If you wanted to send a PR implementing this feature, it is possible it would be accepted (depending on how intrusive of a change it is, how it is implemented, etc).

Although I warn that packaging with GHC is pretty complex.  I don't know if you're going to find a good solution here.
