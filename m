From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: set LD_LIBRARY_PATH in shellHook
Date: Tue, 02 May 2017 06:58:02 +0000
Message-ID: <25398.r35707243@nixpkgs.nixlore.dev>
In-Reply-To: <25398@nixpkgs.nixlore.dev>
References: <25398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25398#pullrequestreview-35707243
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMHO, the proper way to solve this issue is to call `cabal configure` with appropriate `--extra-libs` flags to register the necessary paths in the Cabal build. Relying on an implicit configuration from the environment is brittle and generally not reproducible. It would be interesting to know how this patch affects people who *do* specify those flags, but use other versions of those libraries than the ones Nix would have picked, because then we'd end up in a situation where Cabal wants to link library version A but Nix sets `LD_LIBRARY_PATH` to library version B. Will that still work correctly?

Anyhow, in any case that path list should be built statically from `systemBuildInputs`.
