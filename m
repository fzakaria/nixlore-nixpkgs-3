From: "Andrey Arapov" <arno@nixaid.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendkim and libmilter: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 15:22:40 +0000
Message-ID: <7211.patch.4cafe9c714f7@nixpkgs.nixlore.dev>
In-Reply-To: <7211@nixpkgs.nixlore.dev>
References: <7211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7211/commits/4cafe9c714f703c39949377d7d0dd1e46e777b8c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmilter/default.nix | 2 ++
 pkgs/development/libraries/opendkim/default.nix  | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/libmilter/default.nix b/pkgs/development/libraries/libmilter/default.nix
index 23083ec77ac3..34c54a125424 100644
--- a/pkgs/development/libraries/libmilter/default.nix
+++ b/pkgs/development/libraries/libmilter/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
       define(\`confINCGRP', \`root')
       define(\`confLIBGRP', \`root')
       APPENDDEF(\`confENVDEF', \`-DNETINET6')
+      define(\`confCCOPTS', \`-fPIE -fstack-protector-all --param ssp-buffer-size=4 -O2 -D_FORTIFY_SOURCE=2')
+      define(\`confLDOPTS', \`-pie -Wl,-z,relro,-z,now')
     EOF
     sh Build -f ./a.m4
   '';
diff --git a/pkgs/development/libraries/opendkim/default.nix b/pkgs/development/libraries/opendkim/default.nix
index 5dfd87c4d84d..03a3e9dccefa 100644
--- a/pkgs/development/libraries/opendkim/default.nix
+++ b/pkgs/development/libraries/opendkim/default.nix
@@ -7,6 +7,12 @@ stdenv.mkDerivation rec {
     sha256 = "01h97h012gcp8rimjbc9mrv4759cnw4flb42ddiady1bmb2p7vy3";
   };
 
+  preConfigure = ''
+    configureFlagsArray=(
+      CFLAGS="-fPIE -fstack-protector-all --param ssp-buffer-size=4 -O2 -D_FORTIFY_SOURCE=2" LDFLAGS="-pie -Wl,-z,relro,-z,now"
+    )
+  '';
+
   configureFlags="--with-openssl=${openssl} --with-milter=${libmilter}";
 
   buildInputs = [openssl libmilter];
