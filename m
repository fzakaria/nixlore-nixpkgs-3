From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/nextcloud: use PHP 7.3 instead of 7.1 by default
Date: Wed, 27 Feb 2019 23:32:17 +0000
Message-ID: <56496.patch.8f1b163b003a@nixpkgs.nixlore.dev>
In-Reply-To: <56496@nixpkgs.nixlore.dev>
References: <56496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56496/commits/8f1b163b003aa315b8d9e071df9a013875218769
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index b499782da9d6..f1ef9aa35931 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -97,8 +97,8 @@ in {
 
     phpPackages = mkOption {
       type = types.attrs;
-      default = pkgs.php71Packages;
-      defaultText = "pkgs.php71Packages";
+      default = pkgs.php73Packages;
+      defaultText = "pkgs.php73Packages";
       description = ''
         Overridable attribute of the PHP packages set to use.  If any caching
         module is enabled, it will be taken from here.  Therefore it should
@@ -361,7 +361,7 @@ in {
 
       services.phpfpm = {
         phpOptions = phpOptionsExtensions;
-        phpPackage = pkgs.php71;
+        phpPackage = pkgs.php73;
         pools.nextcloud = let
           phpAdminValues = (toKeyValue
             (foldr (a: b: a // b) {}
