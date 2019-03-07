From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dynamic libraries are not linked in ghci when using `nix-shell --run cabal new-repl`
Date: Thu, 07 Mar 2019 17:41:17 +0000
Message-ID: <56860.c470623859@nixpkgs.nixlore.dev>
In-Reply-To: <56860@nixpkgs.nixlore.dev>
References: <56860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56860#issuecomment-470623859
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked, the changes in https://github.com/NixOS/nixpkgs/pull/46453 have nothing to do with this failure, it didn't work before either.

The generic Haskell build seems to add `--extra-lib-dirs` to the `configureFlags`, later to be used by `cabal configure`, which Haskell nix-shell's don't do: https://github.com/NixOS/nixpkgs/blob/6a69ce97506d5a3801418a8872fb73f52efe2b46/pkgs/development/haskell-modules/generic-builder.nix#L286-L288

I guess that's a problem with how Haskell nix-shell's work differently in that they are totally separate from the package itself, so they also don't export the appropriate `configurePhase`, which would solve this problem.
