From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otel-desktop-viewer: 0.9.0 -> 0.10.1
Date: Sat, 12 Dec 2026 00:02:46 +0000
Message-ID: <601091.patch.6719be2723d0@nixpkgs.nixlore.dev>
In-Reply-To: <601091@nixpkgs.nixlore.dev>
References: <601091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601091/commits/6719be2723d0a609cd9d81ec163229bee7b9291e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otel-desktop-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index 83c182a00e51..9476e039683f 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "otel-desktop-viewer";
-  version = "0.9.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "CtrlSpice";
     repo = "otel-desktop-viewer";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-F9kDQ13evMIeI+FHZO8LPKb8WKx1P/4Xoq0+fNKAaRI=";
+    hash = "sha256-SHc4GgXv/Afatck5YSaxyttrmkxvIwOo5F0Pw6Xzros=";
   };
 
   # NOTE: This project uses Go workspaces, but 'buildGoModule' does not support
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
   #
   # cf. https://github.com/NixOS/nixpkgs/issues/203039
   proxyVendor = true;
-  vendorHash = "sha256-N6PgfZsrJQ9GjzIdZBeavWVVsh3tjhcL6b7BmruN6LM=";
+  vendorHash = "sha256-vTfRikyuKOtiIGKLynPpHsjSKzvTjsoSI7ovU5ZuQMI=";
 
   ldflags = [
     "-s"
