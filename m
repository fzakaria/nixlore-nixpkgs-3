From: "aaron levin" <vilevin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Rename gcloud to google-cloud-sdk and clean-up
Date: Tue, 14 Oct 2014 21:59:32 +0000
Message-ID: <4528.patch.cc29b39eda66@nixpkgs.nixlore.dev>
In-Reply-To: <4528@nixpkgs.nixlore.dev>
References: <4528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4528/commits/cc29b39eda66f487b143025ff9675b12aec4ea82
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/gcloud/default.nix  | 27 ---------------
 .../google-cloud-sdk/default.nix              | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 35 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/tools/virtualization/gcloud/default.nix
 create mode 100644 pkgs/tools/virtualization/google-cloud-sdk/default.nix

diff --git a/pkgs/tools/virtualization/gcloud/default.nix b/pkgs/tools/virtualization/gcloud/default.nix
deleted file mode 100644
index c8e6c1285f45..000000000000
--- a/pkgs/tools/virtualization/gcloud/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, fetchurl, python, jre, which }:
-
-stdenv.mkDerivation {
-
-  name = "gcloud";
-  src = fetchurl {
-    url = "https://dl.google.com/dl/cloudsdk/release/google-cloud-sdk.tar.gz";
-    sha256 = "cc649eb16195c73c2668a73931e46635dd02fc24090cf137a20806b11911c705";
-  };
-
-  buildInputs = [ python jre which ];
-
-  installPhase = 
-    ''
-      export HOME=$out
-      python bin/bootstrapping/install.py --usage-reporting false --disable-installation-options --path-update false --bash-completion false
-      cp -r bin $out/bin
-      cp -r lib $out/lib
-    '';
-
-  meta = {
-    homepage = https://cloud.google.com/sdk/;
-    description = "oogle Cloud SDK contains tools and libraries that enable you to easily create and manage resources on Google Cloud Platform, including App Engine, Compute Engine, Cloud Storage, BigQuery, Cloud SQL, and Cloud DNS.";
-    license = stdenv.lib.licenses.asl20;
-  };
-}
-
diff --git a/pkgs/tools/virtualization/google-cloud-sdk/default.nix b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
new file mode 100644
index 000000000000..7f3adf62f712
--- /dev/null
+++ b/pkgs/tools/virtualization/google-cloud-sdk/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, python, jre, which }:
+
+stdenv.mkDerivation {
+
+  name = "google-cloud-sdk";
+  src = fetchurl {
+    url = "https://dl.google.com/dl/cloudsdk/release/google-cloud-sdk.tar.gz";
+    sha256 = "cc649eb16195c73c2668a73931e46635dd02fc24090cf137a20806b11911c705";
+  };
+
+  buildInputs = [ python jre which ];
+
+  preConfigure =
+    ''
+      # google-cloud-sdk writes some things to $HOME during installation.
+      export HOME=$(pwd)/fake-home
+      mkdir -p $HOME
+      mkdir $out
+    '';
+
+  installPhase =
+    ''
+      python bin/bootstrapping/install.py --usage-reporting false --disable-installation-options --path-update false --bash-completion false
+      ls -al
+      cp -r ./* $out
+    '';
+
+  meta = {
+    homepage = https://cloud.google.com/sdk/;
+    description = "Google Cloud SDK contains tools and libraries that enable you to easily create and manage resources on Google Cloud Platform, including App Engine, Compute Engine, Cloud Storage, BigQuery, Cloud SQL, and Cloud DNS.";
+    license = stdenv.lib.licenses.asl20;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab9666e86f5a..7d97b889850d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1204,7 +1204,7 @@ let
     gtk = gtk2;
   };
 
-  gcloud = callPackage ../tools/virtualization/gcloud { 
+  google-cloud-sdk = callPackage ../tools/virtualization/google-cloud-sdk {
     python = python27;
     jre = jdk;
   };
