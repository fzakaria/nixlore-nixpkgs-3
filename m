From: "Timon" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-unfree-redistributable: evaluate license expressions
Date: Tue, 15 Dec 2026 20:27:30 +0000
Message-ID: <602941.patch.2a8be78aeeee@nixpkgs.nixlore.dev>
In-Reply-To: <602941@nixpkgs.nixlore.dev>
References: <602941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602941/commits/2a8be78aeeee02e6488ae330a7f592bf8e84225a
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-unfree-redistributable.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-unfree-redistributable.nix b/pkgs/top-level/release-unfree-redistributable.nix
index 8ec12c4c4d2e..67a5dc96ce83 100644
--- a/pkgs/top-level/release-unfree-redistributable.nix
+++ b/pkgs/top-level/release-unfree-redistributable.nix
@@ -80,11 +80,18 @@ let
     );
 
   # Unfree is any license not OSI-approved.
-  isUnfree = pkg: lib.lists.any (l: !(l.free or true)) (lib.lists.toList (pkg.meta.license or [ ]));
+  isUnfree =
+    pkg:
+    lib.lists.any (l: if l ? licenseType then !lib.licenses.isFree l else !(l.free or true)) (
+      lib.lists.toList (pkg.meta.license or [ ])
+    );
 
   # Whenever the license allows re-distribution of the binaries
   isRedistributable =
-    pkg: lib.lists.any (l: l.redistributable or false) (lib.lists.toList (pkg.meta.license or [ ]));
+    pkg:
+    lib.lists.all (
+      l: if l ? licenseType then lib.licenses.isRedistributable l else l.redistributable or false
+    ) (lib.lists.toList (pkg.meta.license or [ ]));
 
   isSource =
     pkg: !lib.lists.any (x: !(x.isSource)) (lib.lists.toList (pkg.meta.sourceProvenance or [ ]));
