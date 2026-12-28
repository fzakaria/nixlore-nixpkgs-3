From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitfocus-companion: 5.1.4 -> 5.1.5
Date: Mon, 28 Dec 2026 20:41:49 +0000
Message-ID: <608654.patch.c8fa6e902fd2@nixpkgs.nixlore.dev>
In-Reply-To: <608654@nixpkgs.nixlore.dev>
References: <608654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608654/commits/c8fa6e902fd2db5460cde68412483b58acbce3aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bi/bitfocus-companion/builtin-surface-modules.json      | 2 +-
 pkgs/by-name/bi/bitfocus-companion/package.nix              | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bi/bitfocus-companion/builtin-surface-modules.json b/pkgs/by-name/bi/bitfocus-companion/builtin-surface-modules.json
index 07d2621d035e..28d49ae40570 100644
--- a/pkgs/by-name/bi/bitfocus-companion/builtin-surface-modules.json
+++ b/pkgs/by-name/bi/bitfocus-companion/builtin-surface-modules.json
@@ -6,7 +6,7 @@
   },
   "xkeys": {
     "version": "v1.0.2",
-    "tarUrl": "https://s4.bitfocus.io/developer-module-builds/surface/xkeys/v1.0.2-876f00ee194faa57ec14468b7019bbaa516a9e6d/xkeys-v1.0.2.tgz",
+    "tarUrl": "https://developer-module-builds.s4.bitfocus.io/surface/xkeys/v1.0.2-876f00ee194faa57ec14468b7019bbaa516a9e6d/xkeys-v1.0.2.tgz",
     "tarSha": "2d8243d166fdd21208b3c008899a2a2f1c4ab4c5a4a3daebc8f49db3d65809a7"
   }
 }
diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
index d80b099caea8..93e754825438 100644
--- a/pkgs/by-name/bi/bitfocus-companion/package.nix
+++ b/pkgs/by-name/bi/bitfocus-companion/package.nix
@@ -44,7 +44,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "bitfocus-companion";
-  version = "5.1.4";
+  version = "5.1.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     owner = "bitfocus";
     repo = "companion";
     tag = "v${version}";
-    hash = "sha256-MOlSAO5A38UXSr9ZIUEBPhaZOBCGgs1PlAvi5S95eSs=";
+    hash = "sha256-4igr5IcOYx74iO59ylZHrvr0bs/KFTbZX2gT+e4cDPQ=";
   };
 
   passthru.updateScript = ./update.sh;
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
 
   offlineCache = yarn-berry.fetchYarnBerryDeps {
     inherit src missingHashes;
-    hash = "sha256-XqplNcR/if+lsAJai9AGTMfcrvxH5AAAsAwbQP/Hqa8=";
+    hash = "sha256-3aj69kSZNyeV/tK7mrZioFNbWdsyQkyt2KmhBGbYTLc=";
   };
 
   env = {
