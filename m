From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary caches for Haskell packages with profiling enabled?
Date: Fri, 02 Oct 2015 15:47:38 +0000
Message-ID: <10143.c145068371@nixpkgs.nixlore.dev>
In-Reply-To: <10143@nixpkgs.nixlore.dev>
References: <10143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10143#issuecomment-145068371
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's understandable. Thanks. 

What about simply setting `enableLibraryProfiling` for the current Haskell package sets? That would ensure that [profiling-enabled libraries are packaged along with non-profiling-enabled libraries](https://www.haskell.org/cabal/users-guide/installing-packages.html). It would still take some more space, but only about half the space it would take to keep a whole different package set. 

With `enableLibraryProfiling` enabled for a library `foo` depended by `bar`: If `bar` is a library or executable compiled with profiling enabled, then it will use `foo`'s libraries that were compiled compiled with profiling enabled, otherwise it will use `foo`'s libraries that were compiled without profiling enabled. 

Additionally, if somebody needs to compile a particular package with `enableExecutableProfiling`, they can override just that package (which probably won't lead to a recompilation of the whole package set, as this scenario probably means that you are trying to profile that particular executable, and not any package depending on it).
