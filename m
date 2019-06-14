From: "Marek Mahut" <marek.mahut@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] zabbix: adding proxy support
Date: Fri, 14 Jun 2019 15:16:11 +0000
Message-ID: <63130.patch.fa5ac2e83707@nixpkgs.nixlore.dev>
In-Reply-To: <63130@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130/commits/fa5ac2e83707078edc05de3ca0383b8624c5f8e0
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/default.nix | 26 ++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/default.nix b/pkgs/servers/monitoring/zabbix/default.nix
index 4b6bd5e0b250..beb4283d9e9a 100644
--- a/pkgs/servers/monitoring/zabbix/default.nix
+++ b/pkgs/servers/monitoring/zabbix/default.nix
@@ -72,4 +72,30 @@ in
     };
   };
 
+  proxy = stdenv.mkDerivation {
+    name = "zabbix-proxy-${version}";
+
+    inherit src preConfigure;
+
+    configureFlags = [
+      "--enable-proxy"
+      "--with-pgsql"
+    ];
+
+    buildInputs = [ postgresql ];
+
+    postInstall = ''
+      mkdir -p $out/share/zabbix/db/schema
+      cp -prvd create/schema/*.sql $out/share/zabbix/db/schema
+    '';
+
+    meta = with stdenv.lib; {
+      description = "An enterprise-class open source distributed monitoring solution (client-server proxy)";
+      homepage = https://www.zabbix.com/;
+      license = licenses.gpl2;
+      maintainers = [ maintainers.eelco ];
+      platforms = platforms.linux;
+    };
+  };
+
 }
