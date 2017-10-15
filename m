From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] Synchronize Haskell infrastructure with master at f93a019816274bb5d50e605568f2fb567bfd1827.
Date: Sun, 15 Oct 2017 20:32:54 +0000
Message-ID: <30448.patch.33bdb2715c71@nixpkgs.nixlore.dev>
In-Reply-To: <30448@nixpkgs.nixlore.dev>
References: <30448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30448/commits/33bdb2715c713af3e5a0fa20162b535cad813509
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |   16 +
 .../configuration-ghc-7.8.x.nix               |    3 +
 .../configuration-ghc-8.2.x.nix               |   22 +
 .../configuration-ghc-head.nix                |    5 +-
 .../configuration-hackage2nix.yaml            |  270 +-
 .../haskell-modules/configuration-nix.nix     |    6 +
 .../haskell-modules/hackage-packages.nix      | 3349 ++++++++++++++---
 pkgs/development/haskell-modules/lib.nix      |   11 +
 .../haskell/multi-ghc-travis/default.nix      |    6 +-
 9 files changed, 3062 insertions(+), 626 deletions(-)

[nixlore: this patch is 394353 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-head.nix b/pkgs/development/haskell-modules/configuration-ghc-head.nix
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
diff --git a/pkgs/development/tools/haskell/multi-ghc-travis/default.nix b/pkgs/development/tools/haskell/multi-ghc-travis/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/33bdb2715c713af3e5a0fa20162b535cad813509.patch
