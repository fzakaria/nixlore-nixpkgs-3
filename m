From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Tue, 19 Jun 2018 21:44:31 +0000
Message-ID: <39646.c398556310@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-398556310
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into an issue building 'entropy' with 'ghcjs'. `entropy` uses a custom `Setup.hs` and `setupBuildDepends`.  The short version is that the `package.conf.d` in the build directory contained `.conf` files for ghc packages instead of ghcjs packages. As a result, when ghcjs tried to compile the code, it couldn't find any `js` files for the dependencies. 

This was triggered by the use of `setupHaskellDepends` in the `.nix` file. I am hoping https://github.com/NixOS/nixpkgs/pull/41939 will fix the issue. If not I'll add more details or open a new bug.

UPDATE: building with head fixed this problem as hoped.
