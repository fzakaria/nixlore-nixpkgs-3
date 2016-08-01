From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] znc module: add SSL file options
Date: Mon, 01 Aug 2016 15:38:48 +0000
Message-ID: <17427.patch.66485a789bcd@nixpkgs.nixlore.dev>
In-Reply-To: <17427@nixpkgs.nixlore.dev>
References: <17427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17427/commits/66485a789bcdeb6cd649c15278f554d0cd7fe3e4
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/znc.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
index 30b549db563c..7e8cbb081e36 100644
--- a/nixos/modules/services/networking/znc.nix
+++ b/nixos/modules/services/networking/znc.nix
@@ -30,6 +30,8 @@ let
   mkZncConf = confOpts: ''
     Version = 1.6.3
     ${concatMapStrings (n: "LoadModule = ${n}\n") confOpts.modules}
+    ${if notNull confOpts.sslCert then "SSLCertFile = " + confOpts.sslCert else cfg.dataDir + "/znc.pem"}
+    ${if notNull confOpts.sslKey then "SSLKeyFile = " + confOpts.sslKey else ""}
 
     <Listener l>
             Port = ${toString confOpts.port}
@@ -256,7 +258,23 @@ in
           example = true;
           type = types.bool;
           description = ''
-            Indicates whether the ZNC server should use SSL when listening on the specified port. A self-signed certificate will be generated.
+            Indicates whether the ZNC server should use SSL when listening on the specified port. If `sslCert` and `sslKey` are not given, a self-signed certificate will be generated.
+          '';
+        };
+
+        sslCert = mkOption {
+          default = "";
+          type = types.str;
+          description = ''
+            SSL certificate to use.
+          '';
+        };
+
+        sslKey = mkOption {
+          default = "";
+          type = types.str;
+          description = ''
+            SSL key to use.
           '';
         };
 
