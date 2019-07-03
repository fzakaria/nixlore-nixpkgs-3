From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix fails when Cabal 2.4 wildcard paths feature is used
Date: Wed, 03 Jul 2019 08:34:37 +0000
Message-ID: <64173.c507997029@nixpkgs.nixlore.dev>
In-Reply-To: <64173@nixpkgs.nixlore.dev>
References: <64173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64173#issuecomment-507997029
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at this, but I am having trouble getting the branch you linked to working with just plain `cabal`.

At the end of the nix-build for Haskell packages, `Setup install` or `Setup copy` is called:

https://github.com/NixOS/nixpkgs/blob/f3282c8d1e0ce6ba5d9f6aeddcfad51d879c7a4a/pkgs/development/haskell-modules/generic-builder.nix#L409-L413

This is what is failing.

However, I couldn't figure out why this would be failing, so I tried to reproduce it with just `cabal`.  `Setup install` and `Setup copy` should be relatively similar to just calling `cabal install`, `cabal copy`, or `cabal new-install`.

Each of these commands appears to fail as well.

First, the setup for running `cabal`:

```console
$ git clone ...
$ cd ormolu/
$ nix-shell
```

Now try with `cabal copy`:

```
$ cabal build
(succeeds...)
$ cabal copy
/home/illabout/.cabal/share/x86_64-linux-ghc-8.6.4/ormolu-0.0.1.0/data/examples/import: copyFile: does not exist (No such file or directory)
```

Try with `cabal install`:

```
$ cabal install
Resolving dependencies...
Starting     ormolu-0.0.1.0
Building     ormolu-0.0.1.0
Failed to install ormolu-0.0.1.0
Build log ( /home/illabout/.cabal/logs/ghc-8.6.4/ormolu-0.0.1.0-FG1czeAr5Q63OC8on7h99e.log ):
cabal: Entering directory '.'
Configuring ormolu-0.0.1.0...
Preprocessing library for ormolu-0.0.1.0..
Building library for ormolu-0.0.1.0..
Preprocessing executable 'ormolu' for ormolu-0.0.1.0..
Building executable 'ormolu' for ormolu-0.0.1.0..
/home/illabout/.cabal/share/x86_64-linux-ghc-8.6.4/ormolu-0.0.1.0/data/examples/import: copyFile: does not exist (No such file or directory)
cabal: Leaving directory '.'
cabal: Error: some packages failed to install:
ormolu-0.0.1.0-FG1czeAr5Q63OC8on7h99e failed during the final install step.
The exception was:
ExitFailure 1
```

Try with `cabal new-install`:

```
$ cabal new-build
(succeeds...)
$ cabal new-install exe:ormolu
Resolving dependencies...
Build profile: -w ghc-8.6.4 -O1
In order, the following will be built (use -v for more details):
 - ormolu-0.0.1.0 (lib) (requires build)
 - ormolu-0.0.1.0 (exe:ormolu) (requires build)
Starting     ormolu-0.0.1.0 (lib)
Building     ormolu-0.0.1.0 (lib)
Installing   ormolu-0.0.1.0 (lib)
Warning: Some package(s) failed to build. Try rerunning with -j1 if you can't
see the error.

Failed to build ormolu-0.0.1.0. The failure occurred during the final install
step.
Build log (
/home/illabout/.cabal/logs/ghc-8.6.4/ormolu-0.0.1.0-92a9154ca931fd51a93dff32cdbea6dc0ddb6dbdc5d057c74b04741d826ca4f7.log
):
Configuring library for ormolu-0.0.1.0..
Preprocessing library for ormolu-0.0.1.0..
Building library for ormolu-0.0.1.0..
[ 1 of 33] Compiling Ormolu.Anns      ( src/Ormolu/Anns.hs, dist/build/Ormolu/Anns.o )
[ 2 of 33] Compiling Ormolu.CommentStream ( src/Ormolu/CommentStream.hs, dist/build/Ormolu/CommentStream.o )
[ 3 of 33] Compiling Ormolu.Config    ( src/Ormolu/Config.hs, dist/build/Ormolu/Config.o )
...
[32 of 33] Compiling Ormolu.Diff      ( src/Ormolu/Diff.hs, dist/build/Ormolu/Diff.o )
[33 of 33] Compiling Ormolu           ( src/Ormolu.hs, dist/build/Ormolu.o )
/home/illabout/.cabal/store/ghc-8.6.4/incoming/new-12791/home/illabout/.cabal/store/ghc-8.6.4/ormolu-0.0.1.0-92a9154ca931fd51a93dff32cdbea6dc0ddb6dbdc5d057c74b04741d826ca4f7/share/data/printer: copyFile: does not exist (No such file or directory)
cabal: Failed to build ormolu-0.0.1.0 (which is required by exe:ormolu from
ormolu-0.0.1.0). See the build log above for details.
```

The cabal documentation suggests that the `data-files` line in `ormolu.cabal` should work, so my guess is that this is a cabal bug:

https://cabal.readthedocs.io/en/latest/developing-packages.html#pkg-field-data-files
