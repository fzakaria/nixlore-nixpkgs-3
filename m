From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new version of base-compat breaks cryptol build
Date: Mon, 05 Nov 2018 20:59:29 +0000
Message-ID: <49804.c436032590@nixpkgs.nixlore.dev>
In-Reply-To: <49804@nixpkgs.nixlore.dev>
References: <49804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49804#issuecomment-436032590
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would ask for a new release at https://github.com/GaloisInc/cryptol. We automate package updates in Nixpkgs, and it follows the Stackage LTS. You can also ask for cryptol to be added to Stackage's set.

You can also manually handle these kinds of thing with overrides:
```
let nixpkgs = import <nixpkgs> {};
    inherit (nixpkgs) haskell;
in (haskell.packages.ghc843
    .extend (haskell.lib.packageSourceOverrides { base-compat = "0.9.3"; })
).cryptol
```
