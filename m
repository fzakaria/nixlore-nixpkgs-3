From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] owncloud: make .htaccess available
Date: Tue, 20 Jan 2015 13:47:10 +0000
Message-ID: <5869.patch.3ed397716634@nixpkgs.nixlore.dev>
In-Reply-To: <5869@nixpkgs.nixlore.dev>
References: <5869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5869/commits/3ed3977166344f0fcada575234f2939f925e34f1
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/owncloud.nix | 4 ++++
 pkgs/servers/owncloud/default.nix                            | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/owncloud.nix b/nixos/modules/services/web-servers/apache-httpd/owncloud.nix
index 0856f322f77c..3bea3c3ee1dd 100644
--- a/nixos/modules/services/web-servers/apache-httpd/owncloud.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/owncloud.nix
@@ -352,6 +352,10 @@ rec {
       RewriteEngine On
       RewriteCond %{DOCUMENT_ROOT}%{REQUEST_URI} !-f
       RewriteCond %{DOCUMENT_ROOT}%{REQUEST_URI} !-d
+
+      <Directory ${pkgs.owncloud}>
+        ${builtins.readFile "${pkgs.owncloud}/.htaccess"}
+      </Directory>
     '';
 
   globalEnvVars = [
diff --git a/pkgs/servers/owncloud/default.nix b/pkgs/servers/owncloud/default.nix
index a1389a1e3d30..ef01a3976bcc 100644
--- a/pkgs/servers/owncloud/default.nix
+++ b/pkgs/servers/owncloud/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   installPhase =
     ''
       mkdir -p $out
-      cp -r * $out
+      find . -maxdepth 1 -execdir cp -r '{}' $out \;
 
       substituteInPlace $out/lib/base.php \
         --replace 'OC_Config::$object = new \OC\Config(self::$configDir);' \
