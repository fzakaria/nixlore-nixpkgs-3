From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apache service: Minor editing of configuration descriptions
Date: Tue, 25 Aug 2015 06:35:20 +0000
Message-ID: <9435.patch.4bfdb9b93e41@nixpkgs.nixlore.dev>
In-Reply-To: <9435@nixpkgs.nixlore.dev>
References: <9435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9435/commits/4bfdb9b93e41c6fb52789c5e983baebf9af2c865
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 4 ++--
 .../web-servers/apache-httpd/per-server-options.nix         | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 3cade35737e0..416a587e52cf 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -577,7 +577,7 @@ in
       enablePHP = mkOption {
         type = types.bool;
         default = false;
-        description = "Whether to enable the PHP module.";
+        description = "Enable the PHP module.";
       };
 
       phpOptions = mkOption {
@@ -626,7 +626,7 @@ in
       enableCompression = mkOption {
         type = types.bool;
         default = false;
-        description = "Enable compression of responses using mod_deflate.";
+        description = "Enable compression of responses using <literal>mod_deflate</literal>.";
       };
 
       verifyConfig = mkOption {
diff --git a/nixos/modules/services/web-servers/apache-httpd/per-server-options.nix b/nixos/modules/services/web-servers/apache-httpd/per-server-options.nix
index 5abcc5e74900..01b7191df926 100644
--- a/nixos/modules/services/web-servers/apache-httpd/per-server-options.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/per-server-options.nix
@@ -36,7 +36,7 @@ with lib;
   enableSSL = mkOption {
     type = types.bool;
     default = false;
-    description = "Whether to enable SSL (https) support.";
+    description = "Enable SSL (https) support.";
   };
 
   # Note: sslServerCert and sslServerKey can be left empty, but this
@@ -115,7 +115,7 @@ with lib;
       </Directory>
     '';
     description = ''
-      These lines go to httpd.conf verbatim. They will go after
+      These lines go to <filename>httpd.conf</filename> verbatim. They will go after
       directories and directory aliases defined by default.
     '';
   };
@@ -130,7 +130,7 @@ with lib;
     type = types.bool;
     default = false;
     description = ''
-      Whether to enable serving <filename>~/public_html</filename> as
+      Enable serving <filename>~/public_html</filename> as
       <literal>/~<replaceable>username</replaceable></literal>.
     '';
   };
