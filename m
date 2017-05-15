From: "Hugo Tavares Reis" <hugo@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform-inventory: added htr as maintainer
Date: Mon, 15 May 2017 13:06:59 +0000
Message-ID: <25801.patch.21898ff46016@nixpkgs.nixlore.dev>
In-Reply-To: <25801@nixpkgs.nixlore.dev>
References: <25801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25801/commits/21898ff46016cc314c435e97c2ade9a3162964bf
X-GitHub-Login: htr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                        | 1 +
 .../networking/cluster/terraform-inventory/default.nix     | 7 ++++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 59675697978f..33e36c56e31f 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -220,6 +220,7 @@
   hinton = "Tom Hinton <t@larkery.com>";
   hodapp = "Chris Hodapp <hodapp87@gmail.com>";
   hrdinka = "Christoph Hrdinka <c.nix@hrdinka.at>";
+  htr = "Hugo Tavares Reis <hugo@linux.com>";
   iand675 = "Ian Duncan <ian@iankduncan.com>";
   ianwookim = "Ian-Woo Kim <ianwookim@gmail.com>";
   igsha = "Igor Sharonov <igor.sharonov@gmail.com>";
diff --git a/pkgs/applications/networking/cluster/terraform-inventory/default.nix b/pkgs/applications/networking/cluster/terraform-inventory/default.nix
index c86b9d2a61b8..dd4a36807ea1 100644
--- a/pkgs/applications/networking/cluster/terraform-inventory/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-inventory/default.nix
@@ -18,10 +18,11 @@ buildGoPackage rec {
 
   goDeps = ./deps.nix;
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://github.com/adammck/terraform-inventory;
     description = "Terraform state to ansible inventory adapter";
-    platforms = stdenv.lib.platforms.all;
-    license = stdenv.lib.licenses.mit;
+    platforms = platforms.all;
+    license = licenses.mit;
+    maintainers = with maintainers; [ htr ];
   };
 }
