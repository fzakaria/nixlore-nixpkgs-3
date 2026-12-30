From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.typed-process-effectful: unbreak
Date: Wed, 30 Dec 2026 04:03:17 +0000
Message-ID: <609266.patch.38863ff46145@nixpkgs.nixlore.dev>
In-Reply-To: <609266@nixpkgs.nixlore.dev>
References: <609266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609266/commits/38863ff46145019d4f467e264f719febb1638eb0
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml            |  1 -
 .../haskell-modules/configuration-nix.nix            | 12 ++++++++++++
 .../development/haskell-modules/hackage-packages.nix |  2 --
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 2701ae1daa68..205a2bac3126 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -6879,7 +6879,6 @@ broken-packages:
   - typed-encoding # failure in job https://hydra.nixos.org/build/233208093 at 2023-09-02
   - typed-fsm # failure in Running phase: configurePhase in job https://hydra.nixos.org/build/357015851 at 2026-12-23
   - typed-gui # failure in job https://hydra.nixos.org/build/309817848 at 2025-10-15
-  - typed-process-effectful # failure in job https://hydra.nixos.org/build/236684332 at 2023-10-04
   - typed-protocols-doc # failure in job https://hydra.nixos.org/build/311460024 at 2025-11-02
   - typed-session # failure in job https://hydra.nixos.org/build/270089993 at 2024-08-31
   - typed-session-state-algorithm # failure in job https://hydra.nixos.org/build/273462641 at 2024-10-01
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 5787ddabe4ad..8058bb3fc7bf 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -568,6 +568,18 @@ builtins.intersectAttrs super {
     '';
   }) super.shelly;
 
+  typed-process-effectful = overrideCabal (drv: {
+    postPatch =
+      drv.postPatch or ""
+      + "\n"
+      + ''
+        # /usr/bin/env is unavailable in the sandbox
+        substituteInPlace test/Main.hs \
+          --replace-fail 'proc "/usr/bin/env" ["true"]' 'proc "true" []' \
+          --replace-fail 'proc "/usr/bin/env" ["false"]' 'proc "false" []'
+      '';
+  }) super.typed-process-effectful;
+
   # Add necessary reference to gtk3 package
   gi-dbusmenugtk3 = addPkgconfigDepend pkgs.gtk3 super.gi-dbusmenugtk3;
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 93913ec2aed3..83aa6d5632f3 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -730642,8 +730642,6 @@ self: {
       ];
       description = "A binding of the typed-process library for the effectful effect system";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { };
 
