From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: support building with integer-simple
Date: Wed, 01 Feb 2017 09:36:03 +0000
Message-ID: <22121.c276612529@nixpkgs.nixlore.dev>
In-Reply-To: <22121@nixpkgs.nixlore.dev>
References: <22121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22121#issuecomment-276612529
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Peter.

Do you think it makes sense to set `recurseForDerivations = true` in `pkgs.haskell.compiler.integer-simple` causing the underlying compilers to be build by hydra?

Offtopic: I would also prefer to have a binary cache available for packages build with profiling (`enableLibraryProfiling = true;`). At LumiGuide we currently have a hydra job which builds all our Haskell packages and their dependencies with profiling enabled in case we quickly need to profile something.
