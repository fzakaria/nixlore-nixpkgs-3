From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.lib.inNixShell giving false positives
Date: Tue, 25 Aug 2015 19:17:15 +0000
Message-ID: <9438.c134706225@nixpkgs.nixlore.dev>
In-Reply-To: <9438@nixpkgs.nixlore.dev>
References: <9438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9438#issuecomment-134706225
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea how to improve that situation from the Haskell/cabal2nix side, I'm afraid.

`cabal2nix --shell` generates those dual-use expressions that distinguish between builds and shell environments via `pkgs.lib.inNixShell`, and that mechanism is clearly flawed when trying to `nix-build` such an expression from inside of a `nix-shell`.

The only way to avoid that issue, IMHO, is to make sure that no `--shell` output is used for building outside of an interactive development environment, i.e. follow the 3-file-setup as described in the user manual at http://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download-by-type/doc/manual#how-to-create-nix-builds-for-your-own-private-haskell-packages.
