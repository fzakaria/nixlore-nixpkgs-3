From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Sun, 24 Mar 2019 23:31:18 +0000
Message-ID: <56860.c476012777@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-476012777
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti But even `cabal configure` won't be enough, you'll have to pass all the --extra-lib-dirs arguments manually, which would be really painful. If the shell would export a `configurePhase` that contains the appropriate `cabal configure` command to set up a working build environment (and also `configureFlags` while we're at it) that would solve the problem.
