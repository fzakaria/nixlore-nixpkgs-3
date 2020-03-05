From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest broken
Date: Thu, 05 Mar 2020 13:22:47 +0000
Message-ID: <81801.c595226490@nixpkgs.nixlore.dev>
In-Reply-To: <81801@nixpkgs.nixlore.dev>
References: <81801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81801#issuecomment-595226490
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can't see base libraries for some reason

Here's the error in question:
```
Setup: Encountered missing or private dependencies:
base >=4.8.2 && <4.13
...
builder for '/nix/store/mjcbv7sffywbb4d0idcdbxsj74wvq5wm-configurator-pg-0.1.0.3.drv' failed with exit code 1
...
```
What appears to be happening here is that [`configurator-pg-0.1.0.3`](https://hackage.haskell.org/package/configurator-pg-0.1.0.3) has a dependency on `base (>=4.8.2 && <4.13)`, however  GHC-8.8 contains `base-4.13`:

https://gitlab.haskell.org/ghc/ghc/wikis/commentary/libraries/version-history

The easiest way to fix this would be to get a fix upstream released (or even just a Hackage revision if that is all that is needed).

Otherwise, we could have a temporary fix here in nixpkgs.
