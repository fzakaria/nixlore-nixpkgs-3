From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/haskell: Added quickjump option to the haskell mkDerivation
Date: Sat, 28 Dec 2019 11:56:31 +0000
Message-ID: <75942.c569410257@nixpkgs.nixlore.dev>
In-Reply-To: <75942@nixpkgs.nixlore.dev>
References: <75942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75942#issuecomment-569410257
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks for creating an evaluation on Hydra for this.  It was easy to see what ended up breaking.

----------------------------------------------------

@mgttlinger If you look in the `generic-builder.nix` file, you can see a couple different version checks for the ghc version.

Here's one you could use as an example:

https://github.com/NixOS/nixpkgs/blob/b9bf8460808e9eac33ec273d708b7586811a8b9e/pkgs/development/haskell-modules/generic-builder.nix#L36

(You'll of course be checking for `8.6` instead of `8.4` though)
