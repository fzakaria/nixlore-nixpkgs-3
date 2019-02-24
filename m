From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/apache-httpd: formating the config file
Date: Sun, 24 Feb 2019 09:57:50 +0000
Message-ID: <56286.patch.bce71ebff77f@nixpkgs.nixlore.dev>
In-Reply-To: <56286@nixpkgs.nixlore.dev>
References: <56286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56286/commits/bce71ebff77fd366661cca82111445f0428f0d2f
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/apache-httpd/default.nix |  2 +-
 pkgs/build-support/writers/default.nix            | 15 +++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 832c8b30ee9d..9e3c44adb703 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -256,7 +256,7 @@ let
   ;
 
 
-  confFile = pkgs.writeText "httpd.conf" ''
+  confFile = pkgs.writers.writeHttpdConfig "httpd.conf" ''
 
     ServerRoot ${pkg}
     ServerName ${config.networking.hostName}
diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index af492d80db01..bce727fdbae5 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -184,6 +184,21 @@ rec {
   writeJSBin = name:
     writeJS "/bin/${name}";
 
+  awkFormatHttpd = builtins.toFile "awkFormat-httpd.awk" ''
+    awk -f
+    {sub(/^[ \t]+/,"");idx=0}
+    /<[^\/]/{ctx++;idx=1}
+    /<\//{ctx--}
+    {id="";for(i=idx;i<ctx;i++)id=sprintf("%s%s", id, "\t");printf "%s%s\n", id, $0}
+  '';
+
+  writeHttpdConfig = name: text: pkgs.runCommand name {
+    inherit text;
+    passAsFile = [ "text" ];
+  } /* sh */ ''
+    ${pkgs.gawk}/bin/awk -f ${awkFormatHttpd} "$textPath" | ${pkgs.gnused}/bin/sed '/^\s*$/d' > $out
+  '';
+
   awkFormatNginx = builtins.toFile "awkFormat-nginx.awk" ''
     awk -f
     {sub(/^[ \t]+/,"");idx=0}
