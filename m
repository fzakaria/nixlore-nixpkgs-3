From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Fri, 23 Mar 2018 17:41:08 +0000
Message-ID: <34376.c375745951@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-375745951
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I had a chat with @hvr (the Cabal maintainer):

* When you have a string literal (`foo = "abc"`) that is exported from a module, GHC directly embeds it into the interface file, which could at most be removed when linking (but apparently isn’t in our case)
* Apart from generating the `Paths_` files, Cabal doesn’t give GHC special instructions
* `strip` doesn’t work very well with cabal-generated binaries

So our problem mostly consists of packages that use `version` and don’t need `bindir`, `datadir`, `libdir` etc. But cabal always generates the whole module and causes the storepaths to be embedded into our results.

My proposal is patching the nixpkgs Cabal, making it possible to provide a list of symbols that should be exported by a package’s `Paths_` file, cause the generated `Paths_` to only contain the mentioned symbols.
In nixpkgs we’d default to only giving `version`, causing build failures for packages that actually need the path symbols. Then we can fix them one by one (preferring patching out the paths if possible).
