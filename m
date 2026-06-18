From: "Andrea Coradi" <andrea@coradi.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutter: fix file picker crash with GTK
Date: Thu, 18 Jun 2026 08:10:55 +0000
Message-ID: <532917.patch.d404e9d30289@nixpkgs.nixlore.dev>
In-Reply-To: <532917@nixpkgs.nixlore.dev>
References: <532917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532917/commits/d404e9d30289164c6b13971bd0ab08e746ddb73a
X-GitHub-Login: andreacoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutter/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cu/cutter/package.nix b/pkgs/by-name/cu/cutter/package.nix
index 4872bb232346..0b16b4f2b361 100644
--- a/pkgs/by-name/cu/cutter/package.nix
+++ b/pkgs/by-name/cu/cutter/package.nix
@@ -7,6 +7,7 @@
   # nativeBuildInputs
   cmake,
   pkg-config,
+  wrapGAppsHook3,
   # Qt
   qt6,
   # buildInputs
@@ -33,6 +34,9 @@ let
       pkg-config
       python3
       qt6.wrapQtAppsHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      wrapGAppsHook3
     ];
 
     propagatedBuildInputs = [
@@ -65,6 +69,11 @@ let
       qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
     '';
 
+    dontWrapGApps = true;
+    preFixup = ''
+      qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    '';
+
     passthru = rec {
       plugins = rizin.plugins // {
         rz-ghidra = rizin.plugins.rz-ghidra.override {
