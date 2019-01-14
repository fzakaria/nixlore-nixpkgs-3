From: "hsenag" <hsenag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Mon, 14 Jan 2019 07:37:27 +0000
Message-ID: <53433.c453920385@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-453920385
X-GitHub-Login: hsenag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MonadFail issue is probably because we don't support base-4.12/ghc-8.6.3 yet (which we should fix), and you're jailbreaking. I think if you built with the vanilla cabal file it would just fail to find a build plan.

I'm not sure about the darcs.1 issue off the top of my head. Is it easy to isolate what triggered that on its own? My immediate suspicion would be the version of Cabal (the library, not cabal-install), we have a custom Setup.hs that often breaks with new versions in weird ways.
