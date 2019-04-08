From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Mon, 08 Apr 2019 16:14:28 +0000
Message-ID: <52439.c480898950@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-480898950
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that we have this problem with GHC 8.4.

I just encountered another bug, where `haddock` in a Stackage resolver with GHC 8.4 segfaulted:

https://github.com/haskell/haddock/issues/928#issuecomment-480896983

There it was fixed by upgrading everything to a Stackage LTS that has GHC 8.6. I wonder whether the underlying source for these segfaults is related.
