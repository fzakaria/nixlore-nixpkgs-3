From: "Jason \"Don\" O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cairo: allow glSupport to be disabled in config
Date: Sat, 29 Jun 2013 21:50:50 +0000
Message-ID: <692.patch.fa5642b04537@nixpkgs.nixlore.dev>
In-Reply-To: <692@nixpkgs.nixlore.dev>
References: <692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/692/commits/fa5642b04537a5413f642dcb68d80785907404db
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 883372b8dcbb..219efec48175 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4118,7 +4118,9 @@ let
   atkmm = callPackage ../development/libraries/atkmm { };
 
   cairo = callPackage ../development/libraries/cairo {
-    glSupport = lib.elem system lib.platforms.mesaPlatforms;
+    glSupport
+      = (config.cairo.gl or true)
+        && lib.elem system lib.platforms.mesaPlatforms;
   };
 
   pixman = callPackage ../development/libraries/pixman { };
