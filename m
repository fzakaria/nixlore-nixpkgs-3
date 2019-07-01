From: "allowthere" <31812983+allowthere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: add command line options
Date: Mon, 01 Jul 2019 18:11:21 +0000
Message-ID: <64045.patch.b8cb2680f974@nixpkgs.nixlore.dev>
In-Reply-To: <64045@nixpkgs.nixlore.dev>
References: <64045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64045/commits/b8cb2680f97419131b490f0e706f12408b3e4b4c
X-GitHub-Login: allowthere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos' caddy release doesn't currently allow changing some command line options.
---
 nixos/modules/services/web-servers/caddy.nix | 33 +++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
index d0b936cb019f..cc03dd0160db 100644
--- a/nixos/modules/services/web-servers/caddy.nix
+++ b/nixos/modules/services/web-servers/caddy.nix
@@ -36,6 +36,36 @@ in {
       type = types.string;
       description = "Email address (for Let's Encrypt certificate)";
     };
+    
+    httpPort = mkOption {
+      default = "80";
+      type = types.string;
+      description = ''Default port to use for HTTP (default "80")'';
+    };
+    
+    httpsPort = mkOption {
+      default = "443";
+      type = types.string;
+      description = ''Default port to use for HTTPS (default "443")'';
+    };
+    
+    port = mkOption {
+      default = "2015";
+      type = types.string;
+      description = ''Default port (default "2015")'';
+    };
+    
+    http2 = mkOption {
+      default = true;
+      type = types.bool;
+      description = "Use HTTP/2 (default true)";
+    };
+    
+    cpu = mkOption {
+      default = "100%";
+      type = types.string;
+      description = ''CPU cap (default "100%")'';
+    };
 
     agree = mkOption {
       default = false;
@@ -71,7 +101,8 @@ in {
       serviceConfig = {
         ExecStart = ''
           ${cfg.package.bin}/bin/caddy -root=/var/tmp -conf=${configFile} \
-            -ca=${cfg.ca} -email=${cfg.email} ${optionalString cfg.agree "-agree"}
+            -ca=${cfg.ca} -email=${cfg.email} ${optionalString cfg.agree "-agree"} -http-port=${cfg.httpPort} \
+            -https-port=${cfg.httpsPort} -port=${cfg.port} -http2=${cfg.http2} -cpu=${cfg.cpu} 
         '';
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Type = "simple";
