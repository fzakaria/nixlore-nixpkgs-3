From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in Haskell overlays for some packages
Date: Tue, 24 Mar 2020 01:14:30 +0000
Message-ID: <83098.c602946932@nixpkgs.nixlore.dev>
In-Reply-To: <83098@nixpkgs.nixlore.dev>
References: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-602946932
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar 

> using a different package set doesn't really solve the problem, it just moves it to a different package set (which is less used, so the problem is less likely to trigger)

That is correct.

> An actual solution (that has the benefit of not bringing another ghc) would be to have cabal2nix come from the non-overriden package set. Is such a thing possible?

This is also correct.  And it should be possible, but I don't believe we have any code currently doing something like this.

---------------------------------------

Could you first send a PR just changing `cabal2nix` to come from a different package set (basically anything other than `haskellPackages`)?  I'd like to merge this in as soon as possible so that the chance people run into these infinite recursion issues is lowered.  You could use something like my diff from above.

After we merge that in, if you'd like to come up with a cleaner solution that creates a separate package set specifically for cabal2nix, we could evaluate whether we want to use that here in nixpkgs.
