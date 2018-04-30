From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell: build Setup.hs with a separate pkgdb
Date: Mon, 30 Apr 2018 17:50:22 +0000
Message-ID: <39735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39735
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my current attempt at fixing #39646.

As outlined in that issue, I turned `Setup.hs` of each project into a separate derivation. This makes sense in the context of cross-compilation generally, as the host architecture for `./Setup` is that of the builder, not of the host which we are building for.

I have tested the first commit by building `pandoc`, `git-annex` and `qtah-generator` (which ships a less trivial `Setup.hs`). Then I faced an issue with derivations produced by `stack2nix` and realised that it was caused by the fact that I ignored `postUnpack` hooks, thus second commit, which, hopefully, addresses it (I am building it at the moment to see if it worked).

In general I am not very happy about doing all this unpacking and patching twice, it would be great if someone hinted me at how this could be done better.

I am sharing this now to get some advice on whether this direction is the right one in general.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39735
base-commit: 29d8149fe9890668ff08649334aca8c26ca595ec
