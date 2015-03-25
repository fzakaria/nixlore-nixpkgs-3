From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod shouldn't pull in emacs by default
Date: Wed, 25 Mar 2015 17:23:08 +0000
Message-ID: <4561.c86130714@nixpkgs.nixlore.dev>
In-Reply-To: <4561@nixpkgs.nixlore.dev>
References: <4561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4561#issuecomment-86130714
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu we have a pattern in the new `emacsPackagesNg` where we pull the ELisp directly from the base package, e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/emacs-packages.nix#L453-L459.

So all that needs to be done is to tell the main `ghc-mod` builder (and others) to skip the ELisp.
