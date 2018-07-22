From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 22 Jul 2018 03:31:38 +0000
Message-ID: <43795.c406838469@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406838469
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have further reduced the number of build errors as of https://github.com/nh2/static-haskell-nix/commit/7e41d26eb7403806d6be5f7046efcea3b05442ab.

I also added functionality to inform nix Haskell packages to `dontCheck` when Stackage says that the test is known to spuriously fail.

## Statistics

* **94.5% of packages work trivially**
* **only `17` of `311` Stackage executables don't easily compile statically**
* in total, only 30 Haskell packages fail to build overall (including the 17 executables, and 13 libraries they depend on)
* see https://github.com/nh2/static-haskell-nix/issues/4 for full details

By specifying some more dependencies, the remaining failures can probably be removed. But I think this is good enough for now.

## Summary of compiling as many Stackage executables as possible

This approach works.

There is a very high chance you can link any Haskell executable you want statically with this tooling.

And it is easy. At worst you have to pass a couple linker flags for your final link ([example](https://github.com/nh2/static-haskell-nix/blob/7e41d26eb7403806d6be5f7046efcea3b05442ab/survey/default.nix#L397-L401)), and perhaps we can automate that away entirely with `pkg-config`.

I consider this a success.

## Getting started with linking your programs statically

To link your exe statically, the simplest way to get started is to add it to [`survey/default.nix`](https://github.com/nh2/static-haskell-nix/blob/master/survey/default.nix), get it to build, and then perhaps strip away everything you don't need (as the file is, well, a survey of all the packages and contains more than you need).

There are a couple upstream fixes I had to make to get this far but I expect those to be merged soon so the file will shrink significantly.
