From: "franckrasolo" <franckrasolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, but disable parallel builds on that arch.
Date: Mon, 08 Oct 2018 06:13:01 +0000
Message-ID: <47901.c427730213@nixpkgs.nixlore.dev>
In-Reply-To: <47901@nixpkgs.nixlore.dev>
References: <47901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47901#issuecomment-427730213
X-GitHub-Login: franckrasolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dhess,

[The last comments](https://ghc.haskell.org/trac/ghc/ticket/15449#comment:13) regarding the _non-deterministic failure on aarch64_ seem to suggest that `enableParallelBuilding` could remain `true` for `Cortex-A53` cores.

What ARM core(s) do you use for your `aarch64` GHC builds?

Based on the above and your (much appreciated) [earlier gists](https://gist.github.com/dhess/f81be9858aef3563cf521f099ba65ab8), I'm currently building `ghc802` on an hexa-core (`A53`) QEMU/Ubuntu 16.04 guest with 16GB of RAM.

Given how long it takes to build both compiler and the full package set for any given version of GHC, and until Hydra has all `aarch64` Haskell packages, I'm planning on setting up a binary cache on Cachix next. I might name it `aarch64-ghc.cachix.org` or more generally `aarch64.cachix.org`.

Would you be interested in pushing your GHC builds there too?
