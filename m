From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/haskellPackages: add nativeBuildInputs to shell env
Date: Wed, 27 Sep 2017 18:11:54 +0000
Message-ID: <28033.c332609074@nixpkgs.nixlore.dev>
In-Reply-To: <28033@nixpkgs.nixlore.dev>
References: <28033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28033#issuecomment-332609074
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peter Simons <notifications@github.com> writes:

> The requirement that builds work outside of `nix-shell` is essential for everyone who uses long-running IDEs, like Emacs, to develop multiple projects with different kinds of environments without qutting and re-starting the IDE every time.

> nix-shell configures gcc-wrapper magic to find those libraries without an explicit search path. Therefore, the build setup is broken once you leave that shell environment. When you pass --extra-{include,lib}-dir, however, then the configured build works fine inside and outside of the nix-shell environment.

Wait. Are you saying that if I `cabal configure` in `nix-shell` I would
get something that is un`cabal build`able outside of `nix-shell`?
Currently? Or with this patch?

I don't really use build environments for my Haskell projects (I just
dump everything into a single `ghcWithPackages`) so I don't really care,
but this sounds crazy to me.
