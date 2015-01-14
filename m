From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages: Should `env` provide `cabal-install`?
Date: Wed, 14 Jan 2015 10:37:27 +0000
Message-ID: <5764.c69897819@nixpkgs.nixlore.dev>
In-Reply-To: <5764@nixpkgs.nixlore.dev>
References: <5764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5764#issuecomment-69897819
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it's better to install `cabal-install` into your normal profile and to start `nix-shell` without `--pure`. That works fine for me, and the generated environment doesn't benefit from the `--pure` flag. Adding `cabal-install` into the generated expression would cause all kinds of trouble for packages that are dependencies of `cabal-install`, obviously, and I woudn't know to resolve that.

I suppose we could add some boolean flag to the generated `shell.nix` file, say `withCabal`, and include `cabal-install` when the user specifies that flag on the command line. Then the choice is up to the user ...
