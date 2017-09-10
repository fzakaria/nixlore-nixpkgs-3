From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] synergy: Add synergy-generate-certs helper script
Date: Sun, 10 Sep 2017 20:56:07 +0000
Message-ID: <29220.patch.af4a312f13b2@nixpkgs.nixlore.dev>
In-Reply-To: <29220@nixpkgs.nixlore.dev>
References: <29220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29220/commits/af4a312f13b2ad17c06150331aadf6eb3cd27198
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/synergy.nix    | 12 +++---
 pkgs/applications/misc/synergy/default.nix | 48 +++++++++++++++++++++-
 2 files changed, 53 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
index ae2b4fe0fe62..b90cc6b90c81 100644
--- a/nixos/modules/services/misc/synergy.nix
+++ b/nixos/modules/services/misc/synergy.nix
@@ -86,11 +86,9 @@ in
           default = false;
           type = types.bool;
           description = ''
-            Whether to enable SSL encryption of the Synergy connection. You
-            will need to prepare an x509 certificate pair, install it at
-            ~/.synergy/SSL/Synergy.pem, and store its fingerprint in
-            ~/.synergy/SSL/Fingerprints/Local.txt.  Please refer to the synergy
-            wiki for details.
+            Whether to enable SSL encryption of the Synergy connection.  The
+            service will generate an SSL keypair on first startup for each user
+            and store its fingerprint in ~/.synergy/SSL/Fingerprints/Local.txt.
           '';
         };
       };
@@ -125,7 +123,9 @@ in
         partOf = optional cfgS.autoStart "graphical-session.target";
         path = [ pkgs.synergy ];
         serviceConfig.ExecStart =
-          "${pkgs.synergy}/bin/synergys -c ${cfgS.configFile} --no-daemon"
+            optionalString (cfgS.enableCrypto)
+                           "${pkgs.synergy}/bin/synergy-generate-certs && "
+          + "${pkgs.synergy}/bin/synergys -c ${cfgS.configFile} --no-daemon"
           + optionalString (cfgS.address != "")    " -a ${cfgS.address}"
           + optionalString (cfgS.screenName != "") " -n ${cfgS.screenName}"
           + optionalString (cfgS.enableCrypto)     " --enable-crypto";
diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
index 3ecc772feaa3..a44ed8f10307 100644
--- a/pkgs/applications/misc/synergy/default.nix
+++ b/pkgs/applications/misc/synergy/default.nix
@@ -1,8 +1,53 @@
 { stdenv, fetchFromGitHub, fetchpatch, cmake, xlibsWrapper, libX11, libXi, libXtst, libXrandr
-, xinput, curl, openssl, unzip }:
+, xinput, curl, openssl, unzip, writeScriptBin }:
 
 with stdenv.lib;
 
+let certgenScript = writeScriptBin "synergy-generate-certs" ''
+  #! ${stdenv.shell}
+  set -e -u
+  pem=~/.synergy/SSL/Synergy.pem
+  fp_file=~/.synergy/SSL/Fingerprints/Local.txt
+
+  mkdir -p ~/.synergy/SSL/Fingerprints
+  if [ -e "$pem" ]; then
+    echo "$pem already exists; _not_ overwriting it" 1>&2
+  else
+    ${openssl}/bin/openssl req \
+        -x509 -nodes \
+        -subj '/CN=Synergy' \
+        -newkey rsa:1024 \
+        -keyout "$pem" -out "$pem"
+    echo "Installed a new cert bundle at $pem" 1>&2
+  fi
+
+  fingerprint=$(
+    ${openssl}/bin/openssl x509 -fingerprint -sha1 -noout -in "$pem" \
+        | cut -d= -f2
+  )
+
+  if [ -e "$fp_file" ]; then
+    echo "$fp_file already exists; _not_ overwriting it" 1>&2
+  else
+    echo "$fingerprint" > "$fp_file"
+  fi
+
+  fp_verify=$(cat "$fp_file")
+
+  if [ "$fingerprint" != "$fp_verify" ]; then
+    echo "$fp_file contents and the actual key fingerprint do not match!" 1>&2
+    echo "Please remove it and re-run this script." 1>&2
+    exit 1
+  fi
+
+
+  echo "On the synergy _client_ system(s), copy this fingerprint into"\
+       "~/.synergy/SSL/Fingerprints/TrustedServers.txt:"
+  echo "$fingerprint"
+'';
+
+in
+
 stdenv.mkDerivation rec {
   name = "synergy-${version}";
   version = "1.8.8";
@@ -53,6 +98,7 @@ stdenv.mkDerivation rec {
     cp ../bin/synergyc $out/bin
     cp ../bin/synergys $out/bin
     cp ../bin/synergyd $out/bin
+    cp ${certgenScript}/bin/synergy-generate-certs $out/bin
   '';
 
   doCheck = true;
