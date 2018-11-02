From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] drop old ghc versions 7.10.3, 8.0.2, and 8.4.3.
Date: Fri, 02 Nov 2018 19:18:45 +0000
Message-ID: <49653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49653
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We keep the latest minor release of each one of the last 3 major releases, which currently are GHC versions 8.2.2, 8.4.4, and 8.6.1. We also have ghc-HEAD, but this doesn't count.

Dropping these compilers implied that we have to drop the corresponding versions of ghcjs, too. We can also drop a shitload of obsolete compiler patches that newer versions no longer need.

At some point, we can probably simplify the generic builder, too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49653
base-commit: 5ca1b19dab954a5b1f59776b4e9ea4b8798bd44d
