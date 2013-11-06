From: "Alex Berg" <chexxor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add HTTPD SSH assertion to check null cert/key.
Date: Wed, 06 Nov 2013 03:32:17 +0000
Message-ID: <1178.patch.df5f4918937d@nixpkgs.nixlore.dev>
In-Reply-To: <1178@nixpkgs.nixlore.dev>
References: <1178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1178/commits/df5f4918937d9285eabb862bd0276a87316d8917
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index e94af76661d1..6836746f8297 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -584,8 +584,8 @@ in
   config = mkIf config.services.httpd.enable {
   
     assertions = [ { assertion = mainCfg.enableSSL == true
-                               -> mainCfg.sslServerCert != null && mainCfg.sslServerCert != ""
-                                    && mainCfg.sslServerKey != null && mainCfg.sslServerKey != "";
+                               -> mainCfg.sslServerCert != null
+                                    && mainCfg.sslServerKey != null;
                      message = "SSL is enabled for HTTPD, but sslServerCert and/or sslServerKey haven't been specified."; }
                  ];
 
