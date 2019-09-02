From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: update tensorflow for 1.14
Date: Mon, 02 Sep 2019 15:57:16 +0000
Message-ID: <67952.rc320007939@nixpkgs.nixlore.dev>
In-Reply-To: <67952.patch.5133e63b057c@nixpkgs.nixlore.dev>
References: <67952@nixpkgs.nixlore.dev> <67952.patch.5133e63b057c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67952#discussion_r320007939
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/tensorflow-packages.nix b/pkgs/development/haskell-modules/tensorflow-packages.nix
> @@ -0,0 +1,310 @@
> [...]
> +/*
> +(echo {
> +  for f in tensorflow{,-core-ops,-logging,-opgen,-ops,-proto,-records{,-conduit},-test}; do
> +    echo $f '= super.callPackage ('
> +    cabal2nix . --subpath $f
> +    echo ') {};'
> +  done
> +echo }) | sed 's1src = ./.;1src = tensorflow-haskell-src;1' | nixfmt

It would be great if there was a separate updater script that basically did the above.

A bunch of other places in nixpkgs have an actual updater script that bumps versions and re-runs commands like this.

Having a script like this would make it much easier for other maintainers to keep the tensorflow stuff updated.
