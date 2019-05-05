From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! Prefer meaningful lib functions for string manipualtion
Date: Sun, 05 May 2019 16:52:59 +0000
Message-ID: <60996.patch.bec04f2c66d1@nixpkgs.nixlore.dev>
In-Reply-To: <60996@nixpkgs.nixlore.dev>
References: <60996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60996/commits/bec04f2c66d1996993f670feab9e9717f08eef7f
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index a4d81d0ea4fa..f524cbc980d9 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -240,10 +240,11 @@ rec {
     };
 
     shell = either path shellPackage // {
-      check = x: (path.check x || shellPackage.check) &&
-        hasPrefix "/var/run/" (toString x) || throw ''
+      check = x: (path.check x || shellPackage.check x) &&
+        (!hasPrefix "/var/run/" (toString x)) || warn ''
           /var/run is deprecated. Please use ${removePrefix "/var" (toString x)} instead of ${x} for your shell.
-        '';
+        '' false;
+      description = "valid shell path or shell package";
     };
 
     path = mkOptionType {
