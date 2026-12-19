From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: fix the Fuloong MiniPC N32 target
Date: Sat, 19 Dec 2026 19:54:48 +0000
Message-ID: <604774.patch.6c0510139f77@nixpkgs.nixlore.dev>
In-Reply-To: <604774@nixpkgs.nixlore.dev>
References: <604774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604774/commits/6c0510139f77e25cbe99385ee591c28642035ec4
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 lib/systems/examples.nix         | 2 +-
 pkgs/top-level/release-cross.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 727007bc13c7..a8cfb40063c6 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -103,7 +103,7 @@ rec {
   // platforms.ben_nanonote;
 
   fuloongminipc = {
-    config = "mipsel-unknown-linux-gnu";
+    config = "mips64el-unknown-linux-gnuabin32";
   }
   // platforms.fuloong2f_n32;
 
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 83545228065e..32ebc3994ccf 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -221,7 +221,7 @@ in
 
   x86_64-cygwin = mapTestOnCross systems.examples.x86_64-cygwin cygwinCommon;
 
-  # Linux on mipsel
+  # Linux on little-endian MIPS
   fuloongminipc = mapTestOnCross systems.examples.fuloongminipc linuxCommon;
   ben-nanonote = mapTestOnCross systems.examples.ben-nanonote linuxCommon;
 
