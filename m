From: "Marek Mahut" <marek.mahut@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] zabbix22: adding proxy support
Date: Fri, 14 Jun 2019 15:16:13 +0000
Message-ID: <63130.patch.0d0071ec2d54@nixpkgs.nixlore.dev>
In-Reply-To: <63130@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130/commits/0d0071ec2d541556b503ff020d5e0abc06b44832
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/2.2.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/2.2.nix b/pkgs/servers/monitoring/zabbix/2.2.nix
index ac0e6bb81f8b..60ee93c828ac 100644
--- a/pkgs/servers/monitoring/zabbix/2.2.nix
+++ b/pkgs/servers/monitoring/zabbix/2.2.nix
@@ -101,4 +101,31 @@ in
     };
   };
 
+  proxy = stdenv.mkDerivation {
+    name = "zabbix-proxy-${version}";
+
+    inherit src preConfigure;
+
+    configureFlags = [
+			"--enable-proxy"
+			"--with-postgresql"
+		];
+
+		buildInputs = [ postgresql ];
+
+    postInstall = ''
+      mkdir -p $out/share/zabbix/db/schema
+      cp -prvd database/postgresql/schema.sql $out/share/zabbix/db/schema/postgresql.sql
+    '';
+
+    meta = with stdenv.lib; {
+      inherit branch;
+      description = "An enterprise-class open source distributed monitoring solution (client-server proxy)";
+      homepage = https://www.zabbix.com/;
+      license = licenses.gpl2;
+      maintainers = [ maintainers.eelco ];
+      platforms = platforms.linux;
+    };
+  };
+
 }
