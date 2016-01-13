From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Wed, 13 Jan 2016 10:18:43 +0000
Message-ID: <12353.c171242995@nixpkgs.nixlore.dev>
In-Reply-To: <12353@nixpkgs.nixlore.dev>
References: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353#issuecomment-171242995
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And/or we can add an attribute that describes the suffix (or prefix of a
suffix) of the resulting path in /nix/store. E.g.
`/nix/store/hash-customprefix-name-version`. Call it `packageGroup` or
whatever, display to the user in nix-env listings and allow to specify
those `nix-env -g emacs -i whatever`.

This way `ghc` packages could have `haskell-` prefix in store paths back
too. I miss those prefixes.
