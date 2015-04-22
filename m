From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make buildLocalCabal available in haskell-ng
Date: Wed, 22 Apr 2015 14:41:50 +0000
Message-ID: <7512.c95214345@nixpkgs.nixlore.dev>
In-Reply-To: <7512@nixpkgs.nixlore.dev>
References: <7512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7512#issuecomment-95214345
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I have seen, `buildLocalCabal` takes a path and a name. It then runs `cabal2nix` on that path, then makes a derivation out of the output, giving it the specified name. It seems to be a nice way to build stuff that I don't intend to put in nixpkgs.

Is there a better way? I'm OK with running `cabal2nix` and storing the output myself, but I'm not OK with having to explicitly pass build dependencies to `callPackage`. Would you do it differently?
