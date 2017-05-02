From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set LD_LIBRARY_PATH in shellHook
Date: Tue, 02 May 2017 17:43:55 +0000
Message-ID: <25398.c298708362@nixpkgs.nixlore.dev>
In-Reply-To: <25398@nixpkgs.nixlore.dev>
References: <25398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25398#issuecomment-298708362
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for having a look, you raise good points. It seems to be a happy coincidence that `cabal build` works at all with the default `cabal configure`, because `ld` knows about `NIX_LDFLAGS`. As you say the proper way is to call `cabal configure` with `--extra-lib-dirs`. We could expose `configureFlags` as an env var similar to the one the main derivation builds and document in the manual that one should call `cabal configure .. $configureFlags` before doing anything with cabal. Personally I'll continue using this, but I can see why we wouldn't want to do this by default.
I've tested it and it appears that "--extra-lib-dirs" takes precedence over "LD_LIBRARY_PATH" for GHCi.
I updated the PR to to use `systemBuildInputs`.
