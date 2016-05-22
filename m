From: "nkaretnikov" <nkaretnikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agda cannot be used with AgdaStdlib from Nixpkgs
Date: Sun, 22 May 2016 12:24:05 +0000
Message-ID: <15617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15617
X-GitHub-Login: nkaretnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that the current state of things is somewhat broken:
1. The version of AgdaStdlib is not tied to Agda, which might cause problems.
2. AgdaStdlib from Nixpkgs cannot be used because Agda attempts to create an interface file next to each library source file, which fails due to a read-only filesystem.

Here's the solution I've found, but I wonder whether we can improve the packages themselves to make this less painful:
1. Install Agda from Nixpkgs via nix-env or nox (I have 2.4.2.3.), so `~/.nix-profile` can be referenced.
2. Clone AgdaStdlib from upstream and switch to the v2.4.0 tag (see above about incompatible versions).
3. Create a `~/bin/agda` shell wrapper (see below) and add that directory to `PATH`.
4. Add this line to `~/.vimrc` to make agda-vim work (I don't use Emacs): `let g:agda_extraincpaths = [$HOME."/agda/agda-stdlib/src"]`.

The wrapper:

```
% cat ~/bin/agda
#!/usr/bin/env bash

set -e

#Agda_datadir=$HOME/agda/agda/src/data       \
#  $HOME/agda/agda/dist/build/agda/agda      \
$HOME/.nix-profile/bin/agda                 \
  --include-path=$(pwd)                     \
  --include-path=$HOME/agda/agda-stdlib/src \
  $@
```

I've also tried building Agda from source by making a shell.nix file with `cabal2nix --shell --sha256 ./. Agda.cabal >
shell.nix` and running: `nix-shell --pure -I ~` (my Nixpkgs clone is in `~/nixpkgs`), `cabal configure && cabal build -j`. That's what the commented out lines are for. Note the `Agda_datadir` variable. It's necessary because Agda uses the `defaultLibDir` function, which relies on the `dist/build/autogen/Paths_Agda.hs` file, which points to nonexistent locations, but it's possible to override with the mentioned environment variable. I'm not using Agda from upstream mainly because agda-vim doesn't support it (yet?).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15617
