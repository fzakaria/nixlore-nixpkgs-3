From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/httpd: always test the generated configuration
Date: Thu, 21 Mar 2019 11:45:52 +0000
Message-ID: <58033.patch.ef86ca4bf3d2@nixpkgs.nixlore.dev>
In-Reply-To: <58033@nixpkgs.nixlore.dev>
References: <58033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58033/commits/ef86ca4bf3d25e15b36fc660a41073fa8752de5f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-servers/apache-httpd/default.nix  | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 1eac5be2f8d3..aa909f04744b 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -318,7 +318,12 @@ let
   '';
 
 
-  confFile = pkgs.writeText "httpd.conf" ''
+  confFile = pkgs.writeTextFile {
+    name = "httpd.conf";
+    checkPhase = ''
+      ${httpd}/bin/apachectl configtext $out
+    '';
+    text = ''
 
     ServerRoot ${httpd}
 
