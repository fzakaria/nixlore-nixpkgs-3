From: "Alojzy Leszcz" <alojzy.leszcz.semester130@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages: unbreak pcre-light, postgresql-simple-interval, one-time-password
Date: Thu, 31 Dec 2026 19:50:23 +0000
Message-ID: <609932.patch.482c997924f1@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/482c997924f1230c4341178d234c556440ce27b2
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231195023.mznM1dsHqR10F_EQle7bxUafs2c1SLHNWvIlAoBrcxQ@z>

---
 .../haskell-modules/configuration-common.nix  | 22 +++++++++++++++++++
 .../configuration-hackage2nix/broken.yaml     |  4 +---
 .../haskell-modules/hackage-packages.nix      |  7 +-----
 3 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6a9fba47be0b..b4b2e69ea312 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3303,6 +3303,28 @@ with haskellLib;
   # 2026-11-05: Adapt tests to Botan 3.14, which rejects DSA groups with
   # q > 256 bits and reports PBKDF2 without a PRF as not implemented
   botan-low = appendPatch ./patches/botan-low-botan-3.14-tests.patch super.botan-low;
+
+  # 2026-12-30: 0.5.0.0 ports pcre-light from PCRE1 to PCRE2. It is newer than the
+  # Hackage snapshot pinned in pkgs/data/misc/hackage, so pin the source until the
+  # snapshot catches up; drop this override then.
+  pcre-light = overrideCabal (drv: {
+    version = "0.5.0.0";
+    src = pkgs.fetchurl {
+      url = "https://hackage.haskell.org/package/pcre-light-0.5.0.0/pcre-light-0.5.0.0.tar.gz";
+      hash = "sha256-BRCNauoiaMQnm4faZfhvQLhD+oIpZNQRiqvixZevxoE=";
+    };
+    # 0.5.0.0 has no Hackage revision; the generated entry's
+    # revision/editedCabalFile belong to 0.4.1.3.
+    revision = null;
+    editedCabalFile = null;
+    librarySystemDepends = (drv.librarySystemDepends or [ ]) ++ [ pkgs.pcre2 ];
+  }) super.pcre-light;
+
+  # 2026-12-30: test suite connects to a live postgres on 127.0.0.1:5432
+  postgresql-simple-interval = dontCheck super.postgresql-simple-interval;
+
+  # 2026-12-31: 3.0.1.0's executable wants optparse-applicative >=0.15 && <0.19
+  one-time-password = doJailbreak super.one-time-password;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index ddfc96ab713c..12a8109c59ab 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -4608,7 +4608,6 @@ broken-packages:
   - one # failure in job https://hydra.nixos.org/build/325268995 at 2026-04-12
   - one-line-aeson-text # failure in job https://hydra.nixos.org/build/307520746 at 2025-09-19
   - one-liner-instances # failure in Running phase: configurePhase in job https://hydra.nixos.org/build/357008574 at 2026-12-23
-  - one-time-password # failure in Running phase: configurePhase in job https://hydra.nixos.org/build/357008607 at 2026-12-23
   - oneormore # failure in job https://hydra.nixos.org/build/233242475 at 2023-09-02
   - online # failure in job https://hydra.nixos.org/build/233195360 at 2023-09-02
   - onpartitions # failure in job https://hydra.nixos.org/build/233226163 at 2023-09-02
@@ -4849,7 +4848,7 @@ broken-packages:
   - pcf-font-embed # failure in job https://hydra.nixos.org/build/233246806 at 2023-09-02
   - pcgen # failure in job https://hydra.nixos.org/build/233195356 at 2023-09-02
   - PCLT # failure in job https://hydra.nixos.org/build/233246845 at 2023-09-02
-  - pcre-light # depends on pcre, which has been dropped from Nixpkgs
+  - pcre-heavy # 1.0.0.4 calls pcre-light internals (c_pcre_exec); needs an upstream PCRE2 port
   - pcre-light-extra # failure in job https://hydra.nixos.org/build/233194585 at 2023-09-02
   - pcubature # failure in job https://hydra.nixos.org/build/253698476 at 2024-03-31
   - pdf-slave-template # failure in job https://hydra.nixos.org/build/233217870 at 2023-09-02
@@ -5111,7 +5110,6 @@ broken-packages:
   - postgresql-replicant # failure in job https://hydra.nixos.org/build/233247943 at 2023-09-02
   - postgresql-resilient # failure in job https://hydra.nixos.org/build/233212362 at 2023-09-02
   - postgresql-simple-bind # failure in job https://hydra.nixos.org/build/233220640 at 2023-09-02
-  - postgresql-simple-interval # failure in job https://hydra.nixos.org/build/307611243 at 2025-09-19
   - postgresql-simple-named # failure in job https://hydra.nixos.org/build/233202481 at 2023-09-02
   - postgresql-simple-opts # failure in job https://hydra.nixos.org/build/252718901 at 2024-03-16
   - postgresql-simple-sop # failure in job https://hydra.nixos.org/build/233249757 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 0919af3c6286..53a21b56b369 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -528178,9 +528178,7 @@ self: {
       ];
       description = "HMAC-Based and Time-Based One-Time Passwords";
       license = lib.meta.getLicenseFromSpdxId "MIT";
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "one-time-password";
-      broken = true;
     }
   ) { };
 
@@ -548574,6 +548572,7 @@ self: {
       license = lib.licenses.publicDomain;
       hydraPlatforms = lib.platforms.none;
       maintainers = [ lib.maintainers.mpscholten ];
+      broken = true;
     }
   ) { };
 
@@ -548629,8 +548628,6 @@ self: {
       ];
       description = "Portable regex library for Perl 5 compatible regular expressions";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { pcre = null; };
 
@@ -575036,8 +575033,6 @@ self: {
       ];
       description = "A simple interval type for PostgreSQL";
       license = lib.meta.getLicenseFromSpdxId "0BSD";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
