From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Tue, 25 Feb 2020 13:02:30 +0000
Message-ID: <80355.c590855343@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-590855343
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.

From past experience, not using the "blessed" llvm version is likely (but not guaranteed, hence the warning) to work, especially if using a later version of llvm. Testing this PR, I have successfully built a working ghc865 on aarch64. I think this probably means that it's ok to ignore the warning on the basis that:
1. GHC is a fairly large and complex haskell package: The fact that we can build it is a reasonably good test of whether the GHC with mismatched llvm is functional.
2. We are slightly distanced from the mismatched ghc+llvm because while it was used to compile ghc865, ghc865 has it's own, correct, version of llvm.

I still can't see exactly what changed/why it worked without propagating llvm before. Is it possible that the ghc822Binary was able to function because it was finding the `opt` and `llc` binaries from the `buildInputs` of the package it was building? That might make sense for building ghc865, which has llvm in its buildInputs, but I can't see why the hscolour build would have `opt` and `llc` in its system path if not propagated from ghc822Binary.

Let me know if there's anything else you'd like me to test with said build of ghc865.
