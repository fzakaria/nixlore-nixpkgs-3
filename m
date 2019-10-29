From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:03 +0000
Message-ID: <72244.patch.64f1c2936c48@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/64f1c2936c489c7cba298052058f76e369351dab
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/elm/packages/README.md          | 25 --------------
 .../compilers/elm/packages/README.org         | 34 +++++++++++++++++++
 2 files changed, 34 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/development/compilers/elm/packages/README.md
 create mode 100644 pkgs/development/compilers/elm/packages/README.org

diff --git a/pkgs/development/compilers/elm/packages/README.md b/pkgs/development/compilers/elm/packages/README.md
deleted file mode 100644
index 5b21736afc00..000000000000
--- a/pkgs/development/compilers/elm/packages/README.md
+++ /dev/null
@@ -1,25 +0,0 @@
-# Elm packages
-
-Mixtures of useful Elm lang tooling containing both Haskell and Node.js based utilities.
-
-## Upgrades
-
-Haskell parts of the ecosystem are using [cabal2nix](https://github.com/NixOS/cabal2nix).
-Please refer to [nix documentation](https://nixos.org/nixpkgs/manual/#how-to-create-nix-builds-for-your-own-private-haskell-packages)
-and [cabal2nix readme](https://github.com/NixOS/cabal2nix#readme) for more information. Elm-format [update scripts](https://github.com/avh4/elm-format/tree/master/package/nix)
-is part of its repository.
-
-Node dependencies are defined in [node-packages.json](node-packages.json).
-[Node2nix](https://github.com/svanderburg/node2nix) is used for generating nix expression
-from this file. Use [generate-node-packages.sh](generate-node-packages.sh) for updates of nix expressions.
-
-## Binwrap Patch
-
-Some node packages might use [binwrap](https://github.com/avh4/binwrap) typically for installing
-[elmi-to-json](https://github.com/stoeffel/elmi-to-json). Binwrap is not compatible with nix.
-To overcome issues with those packages apply [patch-binwrap.nix](patch-binwrap.nix) which essentially does 2 things.
-
-1. It replaces binwrap scripts with noop shell scripts
-2. It uses nix for installing the binaries to expected location in `node_modules`
-
-Example usage be found in `elm/default.nix`.
diff --git a/pkgs/development/compilers/elm/packages/README.org b/pkgs/development/compilers/elm/packages/README.org
new file mode 100644
index 000000000000..21c0840bdf3c
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/README.org
@@ -0,0 +1,34 @@
+* Elm packages
+
+Mixtures of useful Elm lang tooling containing both Haskell and Node.js
+based utilities.
+
+** Upgrades
+
+Haskell parts of the ecosystem are using
+[[https://github.com/NixOS/cabal2nix][cabal2nix]]. Please refer to
+[[https://nixos.org/nixpkgs/manual/#how-to-create-nix-builds-for-your-own-private-haskell-packages][nix
+documentation]] and
+[[https://github.com/NixOS/cabal2nix#readme][cabal2nix readme]] for more
+information. Elm-format
+[[https://github.com/avh4/elm-format/tree/master/package/nix][update
+scripts]] is part of its repository.
+
+Node dependencies are defined in [[file:node-packages.json]].
+[[https://github.com/svanderburg/node2nix][Node2nix]] is used for
+generating nix expression from this file. Use
+[[file:generate-node-packages.sh]] for updates of nix expressions.
+
+** Binwrap Patch
+
+Some node packages might use
+[[https://github.com/avh4/binwrap][binwrap]] typically for installing
+[[https://github.com/stoeffel/elmi-to-json][elmi-to-json]]. Binwrap is
+not compatible with nix. To overcome issues with those packages apply
+[[file:patch-binwrap.nix]] which essentially does 2 things.
+
+1. It replaces binwrap scripts with noop shell scripts
+2. It uses nix for installing the binaries to expected location in
+   =node_modules=
+
+Example usage be found in =elm/default.nix=.
