From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal.mkDerivation shouldn't copy over dist/
Date: Sat, 28 Jun 2014 16:43:01 +0000
Message-ID: <3112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3112
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we have `dist` in a Haskell project that nix copies over to the store, it won't properly re-build  and in the end the we end up with a `dist` directory that was there at copy time rather than the one created during package building.

This means that if you have `dist` and are depending on a project from source, you'll be in for a nasty surprise when the library stops to update even though it looks like the changes are being picked up by nix. See [this gmane thread](http://permalink.gmane.org/gmane.linux.distributions.nixos/13486) for some details and instruction to reproduce.

The best fix I can think of is to never copy or delete straight away the `dist` directory so that cabal can recreate it during build. Forcing recompilation or anything of the sort is sub-par as then we have space loss by copying over useless object files and whatnot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3112
