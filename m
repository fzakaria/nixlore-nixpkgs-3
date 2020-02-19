From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: really use ld.gold
Date: Wed, 19 Feb 2020 07:06:43 +0000
Message-ID: <80466.c588068103@nixpkgs.nixlore.dev>
In-Reply-To: <80466@nixpkgs.nixlore.dev>
References: <80466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80466#issuecomment-588068103
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamse Thanks for taking the time to send a PR for this.

Could explain a little more what this does?

From what I can tell, the original code had attempted to get GHC to use `ld.gold` on linux when using GCC (well, non-llvm), but it didn't correctly pass things like `CFLAGS=-fuse-ld=gold`.  So I'm guessing the result was that GHC wasn't actually using `ld.gold`?

If this is correct, then it seems like it will be a pretty big change if we switch the linker we use for all our haskell packages?  Did you try recompiling a bunch of the Haskell package set with this change?  Did anything break?

Also, if I wanted to test this, what's the best way for me to test that GHC is actually using `ld.gold`?  That is to say, how do I know that this PR is doing what is says it is supposed to be doing?
