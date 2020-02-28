From: "Robert Djubek" <envy1988@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hookup: fix build
Date: Fri, 28 Feb 2020 21:05:30 +0000
Message-ID: <81322.patch.a7cb7899df2c@nixpkgs.nixlore.dev>
In-Reply-To: <81322@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322/commits/a7cb7899df2c2991986a5c4227e5bd7ad1e77641
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build of glirc
---
 pkgs/development/haskell-modules/configuration-common.nix    | 3 +++
 .../haskell-modules/configuration-hackage2nix.yaml           | 5 ++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d0af64c59860..7f5a8d07fb9c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1273,6 +1273,9 @@ self: super: {
   # Support recent versions of fast-logger.
   spacecookie = doJailbreak super.spacecookie;
 
+  # 2020-02-28 this was broken and is needed by glirc -- Kiwi
+  hookup = doJailbreak super.hookup;
+
   # apply patches from https://github.com/snapframework/snap-server/pull/126
   # manually until they are accepted upstream
   snap-server = overrideCabal super.snap-server (drv: {
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 2b95625ad5e1..d9a53f7bb738 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2446,7 +2446,8 @@ package-maintainers:
     # - pipes-mongodb
     - streaming-wai
   kiwi:
-    # - glirc
+    - glirc
+    - hookup
     - matterhorn
     - Unique
   psibi:
@@ -5123,7 +5124,6 @@ broken-packages:
   - gli
   - glicko
   - glider-nlp
-  - glirc
   - GLMatrix
   - glob-posix
   - global
@@ -6023,7 +6023,6 @@ broken-packages:
   - hoodle-types
   - hoogle-index
   - hooks-dir
-  - hookup
   - hoopl
   - hoovie
   - hopencc
