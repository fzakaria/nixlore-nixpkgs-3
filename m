From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/52] cataclysm-dda{,-git}: enable tests
Date: Sun, 04 Oct 2026 18:44:11 +0000
Message-ID: <570239.patch.259903e5dd8e@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/259903e5dd8e2624f3771c09e924c6001f21cbdc
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ca/cataclysm-dda/common.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cataclysm-dda/common.nix b/pkgs/by-name/ca/cataclysm-dda/common.nix
index 0c9e0c874e2d..ce98e9fe2cd7 100644
--- a/pkgs/by-name/ca/cataclysm-dda/common.nix
+++ b/pkgs/by-name/ca/cataclysm-dda/common.nix
@@ -45,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Don't fail on warnings added by newer compilers
     substituteInPlace Makefile --replace-fail '-Werror ' ""
+
+    # Use a fixed random seed and skip the slow tests
+    substituteInPlace tests/Makefile \
+      --replace-fail '--rng-seed time' '--rng-seed 1' \
+      --replace-fail '"crafting_skill_gain" "[slow]\ ~crafting_skill_gain" ' ""
   ''
   # The Makefile hardcodes a macOS deployment target older than libc++ supports
   + optionalString stdenv.hostPlatform.isDarwin ''
@@ -67,11 +72,18 @@ stdenv.mkDerivation (finalAttrs: {
     "NATIVE=osx"
     "CLANG=1"
     "OSX_MIN=${stdenv.hostPlatform.darwinMinVersion}"
-    # The tests are only built, not run or installed, and new_character_test.cpp's std::less
-    # specialization fails to compile with libc++ 22
+    # new_character_test.cpp's std::less specialization fails to compile with libc++ 22
     "TESTS=0"
   ];
 
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  checkTarget = "check";
+
+  preCheck = ''
+    export LC_ALL=C.UTF-8
+  '';
+
   postInstall =
     optionalString tiles ''
       install -Dm644 data/xdg/org.cataclysmdda.CataclysmDDA.svg \
