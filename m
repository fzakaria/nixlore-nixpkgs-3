From: "nalimilan" <nalimilan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: 1.0.0 -> 1.0.1
Date: Sun, 14 Oct 2018 20:11:31 +0000
Message-ID: <48191.c429658345@nixpkgs.nixlore.dev>
In-Reply-To: <48191@nixpkgs.nixlore.dev>
References: <48191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48191#issuecomment-429658345
X-GitHub-Login: nalimilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As it currently stands, there needs to be a lot of manual tweaking to get Julia work on Nixos. For instance, lots of .jl packages depend on Arpack.jl which in turned depend on libarpack. The .so bundled upstream doesn't work on nixos, so one needs to copy the libarpack.so's from nix store manually into the package's directory.

That's due to using an LP64 rather than an ILP64 BLAS. To fix that, you need to pass `USE_BLAS64=1` Unfortunately, OpenBLAS packages are generally LP64, so you either need to build a custom OpenBLAS for Julia, or add an ILP64 package. This is what Fedora does for a few years. If you do that, also adding the `64_` suffix is a good idea to avoid conflicts between symbols if both libraries are loaded at the same time (then you can build Julia with `OPENBLAS_SYMBOLSUFFIX=64_`).
