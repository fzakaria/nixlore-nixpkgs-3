From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ghc.withPackages: can add user arguments to wrapper
Date: Wed, 27 Mar 2019 17:02:40 +0000
Message-ID: <58341.c477256095@nixpkgs.nixlore.dev>
In-Reply-To: <58341@nixpkgs.nixlore.dev>
References: <58341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58341#issuecomment-477256095
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying to debug a haskell library used by my program. Everytime I change this library, I need to relaunch the nix-shell of my haskell program to get an up to date ghc environment.
> My idea is to wrap the GHC with an `-i/local/lib/we/debug`. Because the library I debug is also in NIX_GHC_LIBDIR, I wonder if I can prefix NIX_GHC_LIBDIR so that ghc picks the debug version over the one in the environment.

Honestly, I don't think that this makes much sense. First of all, you don't need to wrap `ghc` just to pass some `-i` flag. You can just pass those flags on the command-line or via `stack` or via `cabal`. There's really nothing to be gained by hard-coding the flag into the wrapper script.

Secondly, passing `-i` is probably not going to work. Instead, you'll have to have to mess with `--hide-package` and `--package-db` and flags like that to make the compiler prefer your library over the one found in the system tree.

Personally, I would simply run `cabal get foo-1.2.3` and add a file `cabal.project` to the top-level of my project that says:

~~~
packages: .
          ./foo-1.2.3
~~~

Now, all commands like `cabal new-build` etc. will automatically prefer the local copy of `foo` in the build over the one that's part of `ghc` and edits you make in that local source tree have an immediate effect. I'm sure `stack` can do the same thing.
