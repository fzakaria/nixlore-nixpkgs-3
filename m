From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icepeak: init at 0.7.2
Date: Sat, 07 Mar 2020 02:24:24 +0000
Message-ID: <79155.c596035272@nixpkgs.nixlore.dev>
In-Reply-To: <79155@nixpkgs.nixlore.dev>
References: <79155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79155#issuecomment-596035272
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rkrzr 

There seem to be two remaining problems here.

First, `haskell-updates` was just merged into `master` (and then rebased on top of `master`), so you'll need to rebase this one more time.

Second, The haskell stuff in nixpkgs was recently updated to LTS-15 (which contains GHC-8.8).

It looks like one of the dependencies of `icepeak`, `sqlite-simple-0.4.17.0`, does not compile with GHC-8.8:

```console
$ nix-build -A icepeak --arg config '{allowBroken=true;}'
these derivations will be built:
  /nix/store/6ax4v3rzafkh1dbvkxpilgsmkzyfkssl-sqlite-simple-0.4.17.0.drv
  /nix/store/skpiqb282jlsiypjcrqga5l5aqhxp77d-icepeak-0.7.1.0.drv
...
building '/nix/store/6ax4v3rzafkh1dbvkxpilgsmkzyfkssl-sqlite-simple-0.4.17.0.drv'...
...
Configuring sqlite-simple-0.4.17.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1022:20 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:475:12 in Cabal-3.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:625:20 in Cabal-3.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:65:5 in Cabal-3.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:180:19 in Cabal-3.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:116:27 in Cabal-3.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:5:8 in main:Main
Setup: Encountered missing or private dependencies:
semigroups ==0.18.*

builder for '/nix/store/6ax4v3rzafkh1dbvkxpilgsmkzyfkssl-sqlite-simple-0.4.17.0.drv' failed with exit code 1
cannot build derivation '/nix/store/skpiqb282jlsiypjcrqga5l5aqhxp77d-icepeak-0.7.1.0.drv': 1 dependencies couldn't be built
```

In order to work around this, I tried to jailbreak `sqlite-simple`:

```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3f28ebebd22..26189384731 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1467,4 +1467,8 @@ self: super: {
   # haskell-ci-0.8 needs cabal-install-parsers ==0.1, but we have 0.2.
   haskell-ci = doJailbreak super.haskell-ci;
 
+  # sqlite-simple-0.4.17.0 requires semigroups ==0.18.* while LTS-15 contains
+  # semigroups-0.19.
+  sqlite-simple = doJailbreak super.sqlite-simple;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
```

However, there were still problems with `sqlite-simple`:

```console
$ nix-build -A icepeak --arg config '{allowBroken=true;}'
these derivations will be built:
  /nix/store/6ax4v3rzafkh1dbvkxpilgsmkzyfkssl-sqlite-simple-0.4.17.0.drv
  /nix/store/skpiqb282jlsiypjcrqga5l5aqhxp77d-icepeak-0.7.1.0.drv
...
building '/nix/store/6ax4v3rzafkh1dbvkxpilgsmkzyfkssl-sqlite-simple-0.4.17.0.drv'...
...
Building library for sqlite-simple-0.4.17.0..
[ 1 of 12] Compiling Database.SQLite.Simple.Ok ( Database/SQLite/Simple/Ok.hs, dist/build/Database/SQLite/Simple/Ok.o )

Database/SQLite/Simple/Ok.hs:75:5: error:
    ‘fail’ is not a (visible) method of class ‘Monad’
   |
75 |     fail str = Errors [SomeException (ErrorCall str)]
   |     ^^^^
...
builder for '/nix/store/mz1pcg808mdj1cmbx7vja7a1ggjgkmlx-sqlite-simple-0.4.17.0.drv' failed with exit code 1
cannot build derivation '/nix/store/zkqpgadm5blv9r5qprx68lxgllzl54d6-icepeak-0.7.1.0.drv': 1 dependencies couldn't be built
```

The easiest fix here would be to get the maintainer to make a release of `sqlite-simple` that supported the latest version of `semigroups` and GHC-8.8.  Then `icepeak` could just use that.

Also, if you want to get `sqlite-simple` and `icepeak` in Stackage, you won't have to worry about this problem in the future.

---------------------------------------

Sorry for going back and forth on this so much.
