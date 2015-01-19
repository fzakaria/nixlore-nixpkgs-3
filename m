From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Enable static libraries in "gmp" to allow static linking of Haskell programs.
Date: Mon, 19 Jan 2015 17:38:46 +0000
Message-ID: <5855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5855
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while ago, we picked up the habit of passing a special variant of libgmp to to the GHC build that has static libraries included (unlike our default version of libgmp, which has shared libraries only). The rationale at the time was that this might be useful for people who want to compile statically linked Haskell programs. However, this use case feels rather obscure to me and I wonder whether it's a good idea to build the entire Haskell ecosystem differently than the rest of Nixpkgs to support some feature that only a minuscule fraction of the user base will ever use.

If you have an opinion on this matter, please let it be heard!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5855
base-commit: 600135bba506ae93bf418cc484b3d9953a37f9de
