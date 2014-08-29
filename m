From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC compilation results are not deterministic
Date: Fri, 29 Aug 2014 10:21:46 +0000
Message-ID: <3851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3851
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On staging we had recently about 1.5k haskell errors that looked like this http://hydra.nixos.org/build/13754221 (I checked a few and they looked all the same). The errors disappeared after a seemingly unrelated single commit 1f2b636ff62.

Looking at that closer... when I fetch the succeeding requisites from Hydra and build the single build referenced above myself, I do reproduce the error. However, when I only fetch stdenv from Hydra and build the rest myself, the build succeeds! It seems that ghc or something built with it succeeded to build impurely on Hydra, but it was broken in fact. That sounds really dangerous.

CC @peti.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3851
