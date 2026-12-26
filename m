From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/81] mp4v2: fix license
Date: Sat, 26 Dec 2026 17:02:24 +0000
Message-ID: <607698.patch.780e6baed481@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/780e6baed48182effbd96e8614d20e0cc5d6a386
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp4v2/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mp4v2/package.nix b/pkgs/by-name/mp/mp4v2/package.nix
index 3d23b1ce7eaf..4a1120a9130a 100644
--- a/pkgs/by-name/mp/mp4v2/package.nix
+++ b/pkgs/by-name/mp/mp4v2/package.nix
@@ -71,7 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
       practically any type of media.
     '';
     homepage = "https://mp4v2.org";
-    license = lib.licenses.mpl11;
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        isc
+        mpl11
+      ];
     maintainers = with lib.maintainers; [
       Anton-Latukha
       connor-grady
