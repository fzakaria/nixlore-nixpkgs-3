From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-{8.2.2,8.4.2}: fixups mostly for 2-stage cross, musl
Date: Wed, 13 Jun 2018 16:25:29 +0000
Message-ID: <37598.c397000812@nixpkgs.nixlore.dev>
In-Reply-To: <37598@nixpkgs.nixlore.dev>
References: <37598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37598#issuecomment-397000812
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill Which of these branches is more up-to-date / should I use?

haha I honestly don't know.  :/ sorry.

There were other deeper problems that made cross-compiling (musl or no) with GHC problematic,
I think the best solution for static builds would be to build musl-native (`localSystem` instead of `crossSystem`),
which requires having a "bootstrap" GHC that's also musl-native.
I was hoping to get this from these cross efforts, but I'm not sure how to create such a "bootstrap" package appropriately (or at all).

Or maybe cross-compilation with GHC works better now than it did, not sure.
Still building "native" seems less likely to be problematic if we can clear the bootstrap hurdle :).
