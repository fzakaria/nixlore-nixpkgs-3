From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix unusable from within a nix-shell
Date: Tue, 23 May 2017 08:29:35 +0000
Message-ID: <25717.c303328369@nixpkgs.nixlore.dev>
In-Reply-To: <25717@nixpkgs.nixlore.dev>
References: <25717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25717#issuecomment-303328369
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu, are you aware of the `callHackage` function? If you run

    $ nix-build -E 'with import <nixpkgs> {}; haskellPackages.callHackage "hsdns" "1.0" {}'

then you'll automatically get a compiled `hsdns-1.0`, or whatever other package you want. `callHackage` gives you full access to all of Hackage.

There's also `callCabal2nix` and any other goodies in `pkgs/development/haskell-modules/make-package-set.nix`.

Maybe that helps?
