From: "aaron levin" <vilevin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Add google-cloud-sdk
Date: Tue, 14 Oct 2014 21:59:31 +0000
Message-ID: <4528.patch.ff250dbee3b1@nixpkgs.nixlore.dev>
In-Reply-To: <4528@nixpkgs.nixlore.dev>
References: <4528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4528/commits/ff250dbee3b1dfdad7149886ed811397030fc4b0
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/gcloud/default.nix | 27 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  5 ++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/virtualization/gcloud/default.nix

diff --git a/pkgs/tools/virtualization/gcloud/default.nix b/pkgs/tools/virtualization/gcloud/default.nix
new file mode 100644
index 000000000000..c8e6c1285f45
--- /dev/null
+++ b/pkgs/tools/virtualization/gcloud/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, python, jre, which }:
+
+stdenv.mkDerivation {
+
+  name = "gcloud";
+  src = fetchurl {
+    url = "https://dl.google.com/dl/cloudsdk/release/google-cloud-sdk.tar.gz";
+    sha256 = "cc649eb16195c73c2668a73931e46635dd02fc24090cf137a20806b11911c705";
+  };
+
+  buildInputs = [ python jre which ];
+
+  installPhase = 
+    ''
+      export HOME=$out
+      python bin/bootstrapping/install.py --usage-reporting false --disable-installation-options --path-update false --bash-completion false
+      cp -r bin $out/bin
+      cp -r lib $out/lib
+    '';
+
+  meta = {
+    homepage = https://cloud.google.com/sdk/;
+    description = "oogle Cloud SDK contains tools and libraries that enable you to easily create and manage resources on Google Cloud Platform, including App Engine, Compute Engine, Cloud Storage, BigQuery, Cloud SQL, and Cloud DNS.";
+    license = stdenv.lib.licenses.asl20;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd9ec3ebbfb7..ab9666e86f5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1204,6 +1204,11 @@ let
     gtk = gtk2;
   };
 
+  gcloud = callPackage ../tools/virtualization/gcloud { 
+    python = python27;
+    jre = jdk;
+  };
+
   gdmap = callPackage ../tools/system/gdmap { };
 
   genext2fs = callPackage ../tools/filesystems/genext2fs { };
