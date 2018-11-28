From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove reference to unpackaged GHC version
Date: Wed, 28 Nov 2018 03:10:55 +0000
Message-ID: <51050.c442303218@nixpkgs.nixlore.dev>
In-Reply-To: <51050@nixpkgs.nixlore.dev>
References: <51050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51050#issuecomment-442303218
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A good tip was given on irc. To work around teh stack limitation, add in your overlay a fake ghc802 compiler that redirects on another one.
` compiler = prev.haskell.compiler // { ghc802 = prev.haskell.compiler.ghc844; };`
