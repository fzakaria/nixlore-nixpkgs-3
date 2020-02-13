From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Thu, 13 Feb 2020 19:51:10 +0000
Message-ID: <41340.c585941520@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-585941520
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found two more points to this problem (hitting it again today):

1. `NIX_LDFLAGS` already contains duplicated `-L` flags, sneaking them past Cabal directly to the linker. This means no fixes in Cabal can help that.
  * I think the whole `NIX_*FLAGS` variables are just bad hacks and should be avoided wherever possible. **These hacks cause these problems.** Instead, flags should be passed directly to the build systems, as I propose for a similar variable in #79303. I think in nixpkgs we must work to remove these hacks.
2. If you use clang as e.g. the Haskell `-pgmc` compiler (or at least that seems to make the difference for me), then _additionally_ the same variables will be also in `NIX_TARGET_LDFLAGS`, which will _also_ make its way into `COLLECT_GCC_OPTIONS` (in addition to `NIX_LDFLAGS`).

For the second question, **can anybody explain to me what `NIX_TARGET_LDFLAGS` is designed for**? Its uses in the code have zero comments, it's just a pile of bash script without any explanations.
