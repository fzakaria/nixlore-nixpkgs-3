From: "Andrea Coradi" <10401120+andreacoradi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/cu/cutter/package.nix
Date: Thu, 18 Jun 2026 08:10:56 +0000
Message-ID: <532917.patch.f82283f09f30@nixpkgs.nixlore.dev>
In-Reply-To: <532917@nixpkgs.nixlore.dev>
References: <532917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532917/commits/f82283f09f30aa542a0d667b489c6a8c2bc29008
X-GitHub-Login: andreacoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Angel J <78835633+iamanaws@users.noreply.github.com>
---
 pkgs/by-name/cu/cutter/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cu/cutter/package.nix b/pkgs/by-name/cu/cutter/package.nix
index 0af96832e4aa..0b16b4f2b361 100644
--- a/pkgs/by-name/cu/cutter/package.nix
+++ b/pkgs/by-name/cu/cutter/package.nix
@@ -69,6 +69,11 @@ let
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
