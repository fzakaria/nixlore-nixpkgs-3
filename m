From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/haskell: Added quickjump option to the haskell mkDerivation
Date: Fri, 20 Dec 2019 09:31:51 +0000
Message-ID: <75942.c567858030@nixpkgs.nixlore.dev>
In-Reply-To: <75942@nixpkgs.nixlore.dev>
References: <75942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75942#issuecomment-567858030
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How should I ignore that lsp-test thing? It prevents your script from evaluating?

Oh, I see.

If you wanted to figure out what the problem is, you could grep for where lsp-test_0_8_2_0 is used somewhere in `pkgs/development/haskell/` and fix it so it is no longer broken.

------------------------------------

The `haskell-updates` branch gets automatic updates to Haskell packages from Hackage.  For packages that are in Stackage LTS, but also have a later version Hackage, two versions  of the package get created.  So the normal `lsp-test` package is probably the normal version from Stackage LTS, while a later derivation matching the latest version on Hackage is also created.  It appears to used to be named `lsp-test_0_8_2_0.

What probably happened is that the automatic updates to `haskell-updates` created a more recent version of lsp-test, probably called something like `lsp-test_0_9_0_0` or something.

What you can do is to find where lsp-test_0_8_2_0 is incorrectly being used and update it to use lsp-test_0_9_0_0.  This will hopefully work.

If you find that this fixes everything, we'd really appreciate if you send a PR to the `haskell-updates` branch with your fix.

These types of problems happen every once in a while, and we are really grateful with any help we can get fixing things.
