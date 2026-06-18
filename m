From: "Andrea Coradi" <10401120+andreacoradi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/cu/cutter/package.nix
Date: Thu, 18 Jun 2026 08:10:56 +0000
Message-ID: <532917.patch.f2de1d9c6360@nixpkgs.nixlore.dev>
In-Reply-To: <532917@nixpkgs.nixlore.dev>
References: <532917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532917/commits/f2de1d9c63603752df90dedb31ea46caec770326
X-GitHub-Login: andreacoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Angel J <78835633+iamanaws@users.noreply.github.com>
---
 pkgs/by-name/cu/cutter/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cu/cutter/package.nix b/pkgs/by-name/cu/cutter/package.nix
index 3f23fba563b4..e953794e0b04 100644
--- a/pkgs/by-name/cu/cutter/package.nix
+++ b/pkgs/by-name/cu/cutter/package.nix
@@ -74,10 +74,17 @@ let
       "-DCUTTER_QT6=ON"
     ];
 
+    preBuild = ''
+      qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+    '';
     preBuild = ''
       qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
     '';
 
+    dontWrapGApps = true;
+    preFixup = ''
+      qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    '';
     passthru = rec {
       plugins = rizin.plugins // {
         rz-ghidra = rizin.plugins.rz-ghidra.override {
