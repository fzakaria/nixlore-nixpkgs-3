From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal.mkDerivation shouldn't copy over dist/
Date: Fri, 29 May 2015 16:37:41 +0000
Message-ID: <3112.c106866476@nixpkgs.nixlore.dev>
In-Reply-To: <3112@nixpkgs.nixlore.dev>
References: <3112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3112#issuecomment-106866476
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to me like the obvious thing to do is only `filterTree` with `.env`'s `src`. The default builder isn't cluttered for the pull-from-hackage default case, while anybody doing dev locally will be using nix-shell with `.env`. There's still room for error if you nix-shell, cabal-install and then nix-build, but that seems acceptable.
