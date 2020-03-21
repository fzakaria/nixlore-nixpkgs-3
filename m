From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Sat, 21 Mar 2020 13:19:43 +0000
Message-ID: <80355.c602042705@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-602042705
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All of the non-bootstrap GHCs have LLVM (optionally) in `propagatedBuildInputs`. Maybe it's good, maybe it's bad, but it's certainly consistent, and consistency is good. Let's make it consistent and then make it better.

I'd prefer we make it *better*. `propagatedBuildInputs` is not the right place for LLVM. If a platform requires that compiler, then the dependency should be configured in the generic builder, not in the compiler.
