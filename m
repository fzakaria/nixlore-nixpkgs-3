From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Apache service: verify configuration during build
Date: Tue, 25 Aug 2015 06:35:19 +0000
Message-ID: <9435.patch.3b22138c452c@nixpkgs.nixlore.dev>
In-Reply-To: <9435@nixpkgs.nixlore.dev>
References: <9435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9435/commits/3b22138c452c9604b25c1c3dfe8e5ea29e7c5385
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this prevents surprises at activation time
---
 .../web-servers/apache-httpd/default.nix      | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index e3f1a7fb1bda..3cade35737e0 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -10,7 +10,7 @@ let
 
   version24 = !versionOlder httpd.version "2.4";
 
-  httpdConf = mainCfg.configFile;
+  httpdConf = if mainCfg.verifyConfig then verifiedConf else mainCfg.configFile;
 
   php = pkgs.php.override { apacheHttpd = httpd; };
 
@@ -417,6 +417,19 @@ let
     }
   '';
 
+  verifiedConf = pkgs.runCommand "apache.conf" {} ''
+    c=${mainCfg.configFile}
+    trap "echo '==> configuration error, see $c'" ERR
+
+    # Allow testing in sandbox
+    sed -e "s:/run/httpd:$PWD:" -e "/^User /d" -e "/^Group /d" < $c > test-conf.conf
+    mkdir runtime
+
+    echo "verifying Apache configuration, ignore warnings about missing directories"
+    ${httpd}/bin/httpd -f $PWD/test-conf.conf -t
+    cp $c $out
+  '';
+
 
   enablePHP = mainCfg.enablePHP || any (svc: svc.enablePHP) allSubservices;
 
@@ -615,6 +628,12 @@ in
         default = false;
         description = "Enable compression of responses using mod_deflate.";
       };
+
+      verifyConfig = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Verify generated configuration.";
+      };
     }
 
     # Include the options shared between the main server and virtual hosts.
