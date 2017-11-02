From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] zabbix: maintainership, meta cleanup
Date: Thu, 02 Nov 2017 09:15:15 +0000
Message-ID: <31123.patch.41a93e5cf415@nixpkgs.nixlore.dev>
In-Reply-To: <31123@nixpkgs.nixlore.dev>
References: <31123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31123/commits/41a93e5cf415bc3619b15a74f36a56b979c77d2d
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/zabbix/default.nix b/pkgs/servers/monitoring/zabbix/default.nix
index 234aee42c138..d2e6b5a7b91f 100644
--- a/pkgs/servers/monitoring/zabbix/default.nix
+++ b/pkgs/servers/monitoring/zabbix/default.nix
@@ -41,12 +41,12 @@ in
         cp -prvd database/postgresql/schema.sql $out/share/zabbix/db/schema/postgresql.sql
       '';
 
-    meta = {
-      description = "An enterprise-class open source distributed monitoring solution";
+    meta = with stdenv.lib; {
+      description = "An enterprise-class open source distributed monitoring solution (server)";
       homepage = http://www.zabbix.com/;
-      license = "GPL";
-      maintainers = [ stdenv.lib.maintainers.eelco ];
-      platforms = stdenv.lib.platforms.linux;
+      license = licenses.gpl2;
+      maintainers = [ maintainers.srhb ];
+      platforms = platforms.linux;
     };
   };
 
