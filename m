From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: All boot libraries get added to pkgdb
Date: Sat, 07 Jul 2018 09:29:21 +0000
Message-ID: <42069.c403202406@nixpkgs.nixlore.dev>
In-Reply-To: <42069@nixpkgs.nixlore.dev>
References: <42069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42069#issuecomment-403202406
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that https://github.com/NixOS/nixpkgs/blob/95a8cb3ade1ad0e2649f0f3128e90c53964af5e1/pkgs/development/haskell-modules/generic-builder.nix#L277-L286 takes the dependency information from the wrong place. The list of setup dependencies is readily available from `setupHaskellDepends`, but instead of using that accurate information, the loop instead creates an environment using information from Nix's generic builder which, unfortunately, throws `ghc` into that mix. That code in the generic builder ought to be fixed.
