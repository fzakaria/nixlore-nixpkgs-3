From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Different haskell package versions cause cabal hell
Date: Mon, 05 May 2014 20:03:30 +0000
Message-ID: <2527.c42231949@nixpkgs.nixlore.dev>
In-Reply-To: <2527@nixpkgs.nixlore.dev>
References: <2527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2527#issuecomment-42231949
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tasty-quickcheck` requires QuickCheck 2.7 or later. We have no choice but to hard-code that version for this package.

Now, to use `quickcheck-assertions` in the same binary as `tasty-quickcheck` requires an override of the QuickCheck version in `quickcheck-assertions`! This is extremely ugly, I agree. We could hardcode version 2.7 by default in Nixpkgs, which would solve this particular problem. The question is what other kind of builds fail because they link `quickcheck-assertions` yet also depend on an earlier version of QuickCheck?
