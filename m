From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang 3.8 retains runtime reference on the python that built it
Date: Wed, 17 Aug 2016 03:54:31 +0000
Message-ID: <17789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17789
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewrk @vcunat I noticed that clang 3.8 now retains the python that built it, seemingly because you added python to the `buildInputs` and `patchShebangs` now notices it and kills it from python scripts that have been around for a while.

These are the references, all in python shebangs:
- bin/git-clang-format
- bin/scan-view
- bin/set-xcode-analyzer
- share/clang/clang-format-diff.py
- share/clang/clang-tidy-diff.py
- share/clang/run-clang-tidy.py

At least one of those scripts (`git-clang-format`) was in 3.7.1 too, but its shebang was left as `/usr/bin/env python`.

This causes me some pain since it messes quite deeply with the bootstrap sequence in the darwin stdenv. It also feels a little icky that those tiny tools would be retaining a 54M closure for Python.

Not sure what to do to fix it: I could not patch those shebangs, or I could remove those scripts, or I could move them to a separate output. Lastly, I could reshuffle the entire darwin bootstrap to account for those tiny scripts, but I'll let you guess which option I want to do the least 😄 

Any thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17789
