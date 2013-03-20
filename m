From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Push leiningen to 2.1.1.
Date: Wed, 20 Mar 2013 20:53:14 +0000
Message-ID: <399.patch.3fdae2e5d94d@nixpkgs.nixlore.dev>
In-Reply-To: <399@nixpkgs.nixlore.dev>
References: <399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399/commits/3fdae2e5d94d044bb579f19e724d93266d7570ce
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../tools/build-managers/leiningen/default.nix            | 8 ++++----
 .../tools/build-managers/leiningen/lein_2.1.0.patch       | 4 ----
 .../tools/build-managers/leiningen/lein_2.1.1.patch       | 4 ++++
 3 files changed, 8 insertions(+), 8 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/leiningen/lein_2.1.0.patch
 create mode 100644 pkgs/development/tools/build-managers/leiningen/lein_2.1.1.patch

diff --git a/pkgs/development/tools/build-managers/leiningen/default.nix b/pkgs/development/tools/build-managers/leiningen/default.nix
index c85697109f02..3e478767abb6 100644
--- a/pkgs/development/tools/build-managers/leiningen/default.nix
+++ b/pkgs/development/tools/build-managers/leiningen/default.nix
@@ -2,20 +2,20 @@
 
 stdenv.mkDerivation rec {
   pname = "leiningen";
-  version = "2.1.0";
+  version = "2.1.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://raw.github.com/technomancy/leiningen/${version}/bin/lein-pkg";
-    sha256 = "1k1d1dr11jmm166r12wkw6j4wnlxk3p7wkvlk3cxhdrmyacqfrzk";
+    sha256 = "07asjk1pr47mgzf8m1igci9zhik49ycijhliq1mw001n9qqxlf74";
   };
 
   jarsrc = fetchurl {
     url = "https://leiningen.s3.amazonaws.com/downloads/leiningen-${version}-standalone.jar";
-    sha256 = "0y1llnbsgimxg3zpy070j98k1i6y1r0asn4h8aal0db8x3sj49j2";
+    sha256 = "1rzvkc0v66gxv6i5x4w7dn6bvd0dxylsvy7fhp84k9rd7cikk89j";
   };
 
-  patches = ./lein_2.1.0.patch;
+  patches = ./lein_2.1.1.patch;
 
   inherit rlwrap clojure;
 
diff --git a/pkgs/development/tools/build-managers/leiningen/lein_2.1.0.patch b/pkgs/development/tools/build-managers/leiningen/lein_2.1.0.patch
deleted file mode 100644
index 23f6b6247764..000000000000
--- a/pkgs/development/tools/build-managers/leiningen/lein_2.1.0.patch
+++ /dev/null
@@ -1,4 +0,0 @@
-46c47
-< LEIN_JAR=/usr/share/java/leiningen-$LEIN_VERSION-standalone.jar
----
-> LEIN_JAR=$(find $(dirname $0)/../lib -name *-standalone.jar | head -n 1)
diff --git a/pkgs/development/tools/build-managers/leiningen/lein_2.1.1.patch b/pkgs/development/tools/build-managers/leiningen/lein_2.1.1.patch
new file mode 100644
index 000000000000..23f6b6247764
--- /dev/null
+++ b/pkgs/development/tools/build-managers/leiningen/lein_2.1.1.patch
@@ -0,0 +1,4 @@
+46c47
+< LEIN_JAR=/usr/share/java/leiningen-$LEIN_VERSION-standalone.jar
+---
+> LEIN_JAR=$(find $(dirname $0)/../lib -name *-standalone.jar | head -n 1)
