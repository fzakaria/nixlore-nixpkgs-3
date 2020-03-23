From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in Haskell overlays for some packages
Date: Mon, 23 Mar 2020 15:40:39 +0000
Message-ID: <83098.c602681770@nixpkgs.nixlore.dev>
In-Reply-To: <83098@nixpkgs.nixlore.dev>
References: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-602681770
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Correct me if I'm wrong, but using a different package set doesn't really solve the problem, it just moves it to a different package set (which is less used, so the problem is less likely to trigger). An actual solution (that has the benefit of not bringing another ghc) would be to have `cabal2nix` come from the non-overriden package set. Is such a thing possible?
