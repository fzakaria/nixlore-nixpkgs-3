From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New Haskell package: fullstop
Date: Thu, 05 Mar 2015 12:46:26 +0000
Message-ID: <6670.c77357867@nixpkgs.nixlore.dev>
In-Reply-To: <6670@nixpkgs.nixlore.dev>
References: <6670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6670#issuecomment-77357867
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have that package in the `haskell-ng` package set already, but it doesn't seem to be able to compile its test suite:
```
nix-build --option extra-binary-caches http://hydra.nixos.org "<nixpkgs>" -A haskell-ng.packages.ghc784.fullstop
[...]
test/Tests/NLP/FullStop.hs:41:40:
    Ambiguous occurrence ‘assertEqual’
    It could refer to either ‘Test.HUnit.assertEqual’,
                             imported from ‘Test.HUnit’ at test/Tests/NLP/FullStop.hs:5:1-17
                             (and originally defined in ‘Test.HUnit.Base’)
                          or ‘Test.Tasty.HUnit.assertEqual’,
                             imported from ‘Test.Tasty.HUnit’ at test/Tests/NLP/FullStop.hs:7:1-23
                             (and originally defined in ‘tasty-hunit-0.9.1:Test.Tasty.HUnit.Orig’)
```
This should probably be fixed upstream by Eric Kow.
