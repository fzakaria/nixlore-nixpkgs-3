From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.duckling: unbreak
Date: Tue, 15 Dec 2026 07:54:45 +0000
Message-ID: <602674.patch.a6b40ce4d867@nixpkgs.nixlore.dev>
In-Reply-To: <602674@nixpkgs.nixlore.dev>
References: <602674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602674/commits/a6b40ce4d867ab7c80063e87b058858e6f968d82
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215075445.UO4vQmf9wMF9URYELNY898Fphk9koAwDtleSzXRb4l4@z>

---
 .../haskell-modules/configuration-common.nix  | 37 +++++++++++++++++++
 .../configuration-hackage2nix/broken.yaml     |  1 -
 .../haskell-modules/hackage-packages.nix      |  2 -
 3 files changed, 37 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 39b30d6d82ea..b2ac13dc3db4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2239,6 +2239,43 @@ with haskellLib;
     else
       super.cryptohash-sha256;
 
+  # The release on Hackage predates aeson 2.
+  duckling = lib.pipe (super.duckling.override { regex-pcre = self.regex-pcre-builtin; }) [
+    (warnAfterVersion "0.2.0.0")
+    (overrideSrc {
+      version = "0.2.0.1-unstable-2026-03-15";
+      src = pkgs.fetchFromGitHub {
+        owner = "facebook";
+        repo = "duckling";
+        rev = "59a13ff87b1aa8be6b93d387244f8636b26185c5";
+        hash = "sha256-/oxkx8ES5Tz2pmV2lYNXUjkEwdaCN+gdzqSIMatCUsg=";
+      };
+    })
+    doJailbreak
+    # text >= 2 is UTF-8 inside, and deepseq >= 1.5 exports a clashing `Unit`.
+    # https://github.com/facebook/duckling/pull/755
+    (appendPatches [
+      (pkgs.fetchpatch {
+        name = "duckling-text-2.patch";
+        url = "https://github.com/facebook/duckling/commit/f22e3cdd7b77977fe3e9ec75fccd9a0f79c47f97.patch";
+        hash = "sha256-lFICp4qW5Vm6F0cXjSlIILYcEjzXrG+5I6YjFaOGuEU=";
+      })
+      (pkgs.fetchpatch {
+        name = "duckling-deepseq-unit.patch";
+        url = "https://github.com/facebook/duckling/commit/26c6a2a06104a086d44131724b2b87892aee84ee.patch";
+        hash = "sha256-YPxuxSw1kbrCrk1TDJvnVHnOUufzuPgdNDsFQSIv0kM=";
+      })
+    ])
+    (overrideCabal (drv: {
+      # regex-pcre links against pcre (v1), which has been removed from nixpkgs.
+      # This runs before jailbreak-cabal (start of postPatch) drops the bounds matched on.
+      prePatch = (drv.prePatch or "") + ''
+        substituteInPlace duckling.cabal \
+          --replace-fail 'regex-pcre              >=' 'regex-pcre-builtin      >='
+      '';
+    }))
+  ];
+
   # Fixes compilation with GHC 9.0 and above
   # https://hub.darcs.net/shelarcy/regex-compat-tdfa/issue/3
   regex-compat-tdfa =
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index c33bb7bdf31b..2c5d59b407ca 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1486,7 +1486,6 @@ broken-packages:
   - dual # failure in job https://hydra.nixos.org/build/252724683 at 2024-03-16
   - dualizer # failure in job https://hydra.nixos.org/build/233237592 at 2023-09-02
   - duckdb-haskell # failure in job https://hydra.nixos.org/build/318373036 at 2026-01-10
-  - duckling # failure in job https://hydra.nixos.org/build/233247880 at 2023-09-02
   - duet # failure in job https://hydra.nixos.org/build/233219004 at 2023-09-02
   - dump-core # failure in job https://hydra.nixos.org/build/233244428 at 2023-09-02
   - dunai-core # failure in job https://hydra.nixos.org/build/233255804 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index da2c34927a80..aaaed103c4fc 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -212225,8 +212225,6 @@ self: {
       ];
       description = "A Haskell library for parsing text into structured data";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
