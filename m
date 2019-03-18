From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl Haskell cross-build: <command line>: can't load .so/.DLL for: libgmp.so
Date: Mon, 18 Mar 2019 04:27:05 +0000
Message-ID: <57757.c473765962@nixpkgs.nixlore.dev>
In-Reply-To: <57757@nixpkgs.nixlore.dev>
References: <57757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57757#issuecomment-473765962
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nomeata Have you seen https://github.com/nh2/static-haskell-nix ? That is designed to do exactly this.

In particular, it already provides static `cachix` builds; you can build it with a one-liner.

Your specific issue with `libgmp` is fixed [here](https://github.com/nh2/static-haskell-nix/blob/97dd9f518ba15b5b72d603cd9d029767a2b39227/survey/default.nix#L360) in there, one of many overrides for static libraries.

I plan to eventually make an overlay as part of the official `nixpkgs` on top of the new [`pkgsStatic`](https://github.com/NixOS/nixpkgs/pull/48803) work.

You can track the overall progress on #43795.
