From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "check_ssl_cert: init at 1.51.0 (#28069)"
Date: Wed, 09 Aug 2017 10:51:17 +0000
Message-ID: <28070.patch.aaad6d8d1f17@nixpkgs.nixlore.dev>
In-Reply-To: <28070@nixpkgs.nixlore.dev>
References: <28070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28070/commits/aaad6d8d1f17e2e2306a316b5c8e7a4401327b2b
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1db52734ad19aeea18f30f54a6f543f5b0cd1764.
---
 .../nagios/plugins/check_ssl_cert.nix         | 33 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix

diff --git a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix b/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
deleted file mode 100644
index 935b1092e663..000000000000
--- a/pkgs/servers/monitoring/nagios/plugins/check_ssl_cert.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ pkgs, openssl }:
-#with import <nixpkgs> {};
-with pkgs;
-
-stdenv.mkDerivation rec {
-  name = "check_ssl_cert-${version}";
-  version = "1.51.0";
-
-  src = fetchgit {
-    url = https://github.com/matteocorti/check_ssl_cert;
-    rev = "4e31a82008a48cd6efb82914e0bb1e136b339a31"; # v1.51.0
-    sha256 = "1x1lcxxgzvjznn1iyla4hmc02c0vqdbzvd8xj61niknm02q07lcf";
-  };
-
-  buildInputs = [ makeWrapper file ];
-  #nativeBuildInputs = [ makeWrapper ];
-
-  phases = [ "unpackPhase" "installPhase" ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/man
-    cp check_ssl_cert $out/bin
-    cp check_ssl_cert.1 $out/man1
-    wrapProgram $out/bin/check_ssl_cert \
-      --prefix PATH : "${openssl}/bin:${file}/bin"
-  '';
-
-  meta = {
-    description = "A Nagios plugin to check the CA and validity of an X.509 certificate";
-    license = stdenv.lib.licenses.gpl3;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cd996fca06e..e9571367340b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11360,8 +11360,6 @@ with pkgs;
   munin = callPackage ../servers/monitoring/munin { };
 
   nagiosPluginsOfficial = callPackage ../servers/monitoring/nagios/plugins/official-2.x.nix { };
-  
-  checkSSLCert = callPackage ../servers/monitoring/nagios/plugins/check_ssl_cert.nix { };
 
   neo4j = callPackage ../servers/nosql/neo4j { };
 
