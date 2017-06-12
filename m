From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Mon, 12 Jun 2017 16:21:37 +0000
Message-ID: <21200.c307840803@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-307840803
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where would be the best place to put an override for purescript?

I sometimes add these kind of "clean up overrides" for end-user packages into `all-packages.nix`, i.e. for `stack` or for `cabal2nix` so that users can install the minimal version with `nix-env -i <name>`. I suppose `configuration-common.nix` could be an appropriate location, too, though.
