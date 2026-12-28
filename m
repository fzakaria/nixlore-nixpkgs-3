From: "bleetube" <github@blee.tube>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove bleetube
Date: Mon, 28 Dec 2026 21:07:07 +0000
Message-ID: <608664.patch.6c470835e637@nixpkgs.nixlore.dev>
In-Reply-To: <608664@nixpkgs.nixlore.dev>
References: <608664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608664/commits/6c470835e637a982e98291aa1b764bfe24dd0475
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 maintainers/maintainer-list.nix                 | 8 --------
 pkgs/by-name/al/albyhub/bark-ffi-go/default.nix | 2 +-
 pkgs/by-name/al/albyhub/ldk-node-go/default.nix | 2 +-
 pkgs/by-name/al/albyhub/ldk-node/default.nix    | 2 +-
 pkgs/by-name/al/albyhub/package.nix             | 2 +-
 pkgs/by-name/nt/ntfy-alertmanager/package.nix   | 1 -
 6 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 014d29277e5e..58cf84ad1f24 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4044,14 +4044,6 @@
     githubId = 5700358;
     name = "Thomas Blank";
   };
-  bleetube = {
-    email = "git@blee.tube";
-    matrix = "@blee:satstack.cloud";
-    name = "Brian Lee";
-    github = "bleetube";
-    githubId = 77934086;
-    keys = [ { fingerprint = "4CA3 48F6 8FE1 1777 8EDA 3860 B9A2 C1B0 25EC 2C55"; } ];
-  };
   blemouzy = {
     email = "blemouzy.ml@gmail.com";
     github = "blemouzy";
diff --git a/pkgs/by-name/al/albyhub/bark-ffi-go/default.nix b/pkgs/by-name/al/albyhub/bark-ffi-go/default.nix
index f3fea0ce372a..9cb49e669348 100644
--- a/pkgs/by-name/al/albyhub/bark-ffi-go/default.nix
+++ b/pkgs/by-name/al/albyhub/bark-ffi-go/default.nix
@@ -42,6 +42,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://gitlab.com/ark-bitcoin/bark-ffi-bindings";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ bleetube ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/al/albyhub/ldk-node-go/default.nix b/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
index d50b31b72d54..aa8bb68786e0 100644
--- a/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
+++ b/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
@@ -34,6 +34,6 @@ buildGoModule {
     homepage = "https://github.com/getAlby/ldk-node-go";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ bleetube ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/al/albyhub/ldk-node/default.nix b/pkgs/by-name/al/albyhub/ldk-node/default.nix
index b197dc46a767..1ddad8a08d41 100644
--- a/pkgs/by-name/al/albyhub/ldk-node/default.nix
+++ b/pkgs/by-name/al/albyhub/ldk-node/default.nix
@@ -45,6 +45,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ bleetube ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/al/albyhub/package.nix b/pkgs/by-name/al/albyhub/package.nix
index b7b200b5e9f5..2526dc7cbaa4 100644
--- a/pkgs/by-name/al/albyhub/package.nix
+++ b/pkgs/by-name/al/albyhub/package.nix
@@ -139,7 +139,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/getAlby/hub";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ bleetube ];
+    maintainers = [ ];
     mainProgram = "albyhub";
   };
 })
diff --git a/pkgs/by-name/nt/ntfy-alertmanager/package.nix b/pkgs/by-name/nt/ntfy-alertmanager/package.nix
index 508d127c02b3..74db196e649c 100644
--- a/pkgs/by-name/nt/ntfy-alertmanager/package.nix
+++ b/pkgs/by-name/nt/ntfy-alertmanager/package.nix
@@ -21,7 +21,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.agpl3Only;
     mainProgram = "ntfy-alertmanager";
     maintainers = with lib.maintainers; [
-      bleetube
       fpletz
     ];
     platforms = lib.platforms.linux;
