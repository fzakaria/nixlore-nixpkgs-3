From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackage creates infinite recursion in package overrides
Date: Sat, 18 Aug 2018 22:52:12 +0000
Message-ID: <45307.c414091000@nixpkgs.nixlore.dev>
In-Reply-To: <45307@nixpkgs.nixlore.dev>
References: <45307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45307#issuecomment-414091000
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the problem is rather that `time` is a library which is bundled with GHC. 

This example also produces an infinite recursion error : https://gist.github.com/12d835929357758004ddb7e72bd1f4e3

Looking at the dependencies, it's clear why. `time` depends on `QuickCheck` which depends on `random` which depends on `time`. 

So, the way to fix this problem is to not run the tests for `time`.

```
 time = nixpkgs.haskell.lib.dontCheck (super.callHackage "time" "1.6.0.1" {});
```
