From: "Marek Mahut" <marek.mahut@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] zabbix34: adding proxy support
Date: Fri, 14 Jun 2019 15:16:14 +0000
Message-ID: <63130.patch.bd037f0d9a46@nixpkgs.nixlore.dev>
In-Reply-To: <63130@nixpkgs.nixlore.dev>
References: <63130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63130/commits/bd037f0d9a463e61788ef3811e2618b5b1377b57
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/zabbix/3.4.nix | 31 +++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/zabbix/3.4.nix b/pkgs/servers/monitoring/zabbix/3.4.nix
index 72e6fa55b003..335576f38096 100644
--- a/pkgs/servers/monitoring/zabbix/3.4.nix
+++ b/pkgs/servers/monitoring/zabbix/3.4.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pcre, libiconv, openssl }:
+{ stdenv, fetchurl, pcre, libiconv, openssl, postgresql }:
 
 
 let
@@ -37,5 +37,34 @@ in
     };
   };
 
+  proxy = stdenv.mkDerivation {
+    name = "zabbix-proxy-${version}";
+
+    inherit src;
+
+     configureFlags = [
+      "--enable-proxy"
+      "--with-postgresql"
+      "--with-libpcre=${pcre.dev}"
+      "--with-iconv=${libiconv}"
+    ];
+
+    buildInputs = [ postgresql libiconv pcre ];
+
+    postInstall = ''
+      mkdir -p $out/share/zabbix/db/schema
+      cp -pvd database/postgresql/schema.sql $out/share/zabbix/db/schema/postgresql.sql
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
 
