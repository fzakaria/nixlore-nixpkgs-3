From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.cabal-helper build failed on current master
Date: Sat, 30 Dec 2017 16:14:11 +0000
Message-ID: <32969.c354554152@nixpkgs.nixlore.dev>
In-Reply-To: <32969@nixpkgs.nixlore.dev>
References: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969#issuecomment-354554152
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that cabal-helper has a `Custom-Setup` section that restricts to `Cabal<1.25`, but this restriction is not respected by nix. See here: https://hackage.haskell.org/package/cabal-helper-0.7.3.0/src/cabal-helper.cabal
