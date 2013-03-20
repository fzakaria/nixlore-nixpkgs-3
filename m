From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update leiningen to 2.1.0
Date: Wed, 20 Mar 2013 20:53:13 +0000
Message-ID: <399.patch.94733f1e3bca@nixpkgs.nixlore.dev>
In-Reply-To: <399@nixpkgs.nixlore.dev>
References: <399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399/commits/94733f1e3bcac8650995e932c757ee68a151f571
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../tools/build-managers/leiningen/default.nix         | 10 +++++-----
 .../tools/build-managers/leiningen/lein_2.0.0.patch    |  4 ----
 .../tools/build-managers/leiningen/lein_2.1.0.patch    |  4 ++++
 3 files changed, 9 insertions(+), 9 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/leiningen/lein_2.0.0.patch
 create mode 100644 pkgs/development/tools/build-managers/leiningen/lein_2.1.0.patch

diff --git a/pkgs/development/tools/build-managers/leiningen/default.nix b/pkgs/development/tools/build-managers/leiningen/default.nix
index 35c340ae0f95..c85697109f02 100644
--- a/pkgs/development/tools/build-managers/leiningen/default.nix
+++ b/pkgs/development/tools/build-managers/leiningen/default.nix
@@ -2,20 +2,20 @@
 
 stdenv.mkDerivation rec {
   pname = "leiningen";
-  version = "2.0.0";
+  version = "2.1.0";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://raw.github.com/technomancy/leiningen/${version}/bin/lein-pkg";
-    sha256 = "0malymlswxwgh8amkw37qjb8n34ylw3chgbdxgxkq34rkvhv60hb";
+    sha256 = "1k1d1dr11jmm166r12wkw6j4wnlxk3p7wkvlk3cxhdrmyacqfrzk";
   };
 
   jarsrc = fetchurl {
-    url = "https://leiningen.s3.amazonaws.com/downloads/leiningen-2.0.0-standalone.jar";
-    sha256 = "10jvk19mr5dcl5a9kzna9zslh77v3ixi8awhrhxi30dn1yj3r7ck";
+    url = "https://leiningen.s3.amazonaws.com/downloads/leiningen-${version}-standalone.jar";
+    sha256 = "0y1llnbsgimxg3zpy070j98k1i6y1r0asn4h8aal0db8x3sj49j2";
   };
 
-  patches = ./lein_2.0.0.patch;
+  patches = ./lein_2.1.0.patch;
 
   inherit rlwrap clojure;
 
diff --git a/pkgs/development/tools/build-managers/leiningen/lein_2.0.0.patch b/pkgs/development/tools/build-managers/leiningen/lein_2.0.0.patch
deleted file mode 100644
index 23f6b6247764..000000000000
--- a/pkgs/development/tools/build-managers/leiningen/lein_2.0.0.patch
+++ /dev/null
@@ -1,4 +0,0 @@
-46c47
-< LEIN_JAR=/usr/share/java/leiningen-$LEIN_VERSION-standalone.jar
----
-> LEIN_JAR=$(find $(dirname $0)/../lib -name *-standalone.jar | head -n 1)
diff --git a/pkgs/development/tools/build-managers/leiningen/lein_2.1.0.patch b/pkgs/development/tools/build-managers/leiningen/lein_2.1.0.patch
new file mode 100644
index 000000000000..23f6b6247764
--- /dev/null
+++ b/pkgs/development/tools/build-managers/leiningen/lein_2.1.0.patch
@@ -0,0 +1,4 @@
+46c47
+< LEIN_JAR=/usr/share/java/leiningen-$LEIN_VERSION-standalone.jar
+---
+> LEIN_JAR=$(find $(dirname $0)/../lib -name *-standalone.jar | head -n 1)
