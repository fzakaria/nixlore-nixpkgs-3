From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal.mkDerivation shouldn't copy over dist/
Date: Fri, 29 May 2015 22:51:07 +0000
Message-ID: <3112.c106953844@nixpkgs.nixlore.dev>
In-Reply-To: <3112@nixpkgs.nixlore.dev>
References: <3112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3112#issuecomment-106953844
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take back "obvious". Even when developing a package, one might still want to use `nix-build` and `nix-shell` with a hackage package carries no risk, so just filtering with `.env`'s `src` doesn't cut it.

Perhaps cabal2nix could add the filter/`fetchgitlocal` when passed a local path? It is precisely when `src` is local the problems may arise (It's not nix's fault if you commit dist), and since the filter is the local shell.nix/default.nix and not hidden away in the Haskell infrastructure, the user can hardly miss it.
