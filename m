From: "meiersi-da" <meiersi-da@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Nix on OS X
Date: Mon, 26 Sep 2016 07:44:44 +0000
Message-ID: <18506.c249501021@nixpkgs.nixlore.dev>
In-Reply-To: <18506@nixpkgs.nixlore.dev>
References: <18506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18506#issuecomment-249501021
X-GitHub-Login: meiersi-da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to everybody who contributed to this _very_ informative thread! I'm quite new to nix on OS X, so forgive me if the following question is dumb. Why don't we reflect the SDK version into the `system` argument, and consider different releases of OS X to be different operating systems -- at least on a logical level? It seems to me that this would be a (the only?) faithful model that allows us to use the OS X build tools in a logically pure fashion.

Given this increased precision, I would then expect that the following things become possible.
1. Packages can specify lower-bound conditions on the SDK for which they can be built.
2. When building a package on OS X, I can specify the target SDK version, and the `stdenv` appropriately instructs `xcodebuild` on what SDK should be used. This way I can still build packages for older OS X's on a newer build machine.

Thanks to Point 2., one should be able to offer a binary cache for a specific minimal version of OS X without introducing additional compilation overhead. I'm thinking here in particular about the use-case that we have in our company where we distribute developer tools for OS X via `nix`.

To me, the proposed way above seems to be not as nice as having a stdenv with all frameworks built from source. However, given the trouble of building such a stdenv with the code Apple open sources, it seems to me that it would be a nice pragmatic tradeoff with a good semantics. What am I overlooking? How difficult would this to be to implement for `nixpkgs`?
