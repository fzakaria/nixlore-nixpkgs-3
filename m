From: "adamse" <adamse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: really use ld.gold
Date: Wed, 19 Feb 2020 21:39:45 +0000
Message-ID: <80466.c588485015@nixpkgs.nixlore.dev>
In-Reply-To: <80466@nixpkgs.nixlore.dev>
References: <80466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80466#issuecomment-588485015
X-GitHub-Login: adamse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The end result of this PR is that ghc will pass `-fuse-ld=gold` to gcc when ghc calls gcc for linking purposes.

To confirm that ld.gold is used we can look at `ghc --info`, it should contain:
```
 ,("C compiler link flags","-fuse-ld=gold ")
```
after this change. We can also confirm it by looking at the `ghc -v3` output (which I've done for this change for the 8.8.2 version). (I also spent some time confusing myself by looking at the nixpkgs master version of 8.8.2 and finding it did indeed not have nor use `-fuse-ld=gold`.)

I've built the lens library (with dependencies) with 8.8.2.

I've also fired off a `nixpkgs-review pr 80466` but I'm afraid I might run out of diskspace before any meaningful results are obtained. Can I use it more effectively?
