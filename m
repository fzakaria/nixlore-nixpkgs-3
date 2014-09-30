From: "Russell O'Connor" <oconnorr@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add gsutil package.
Date: Tue, 30 Sep 2014 21:00:19 +0000
Message-ID: <4337.patch.5ed66d88cb6f@nixpkgs.nixlore.dev>
In-Reply-To: <4337@nixpkgs.nixlore.dev>
References: <4337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4337/commits/5ed66d88cb6f4cbeeef5fd71c87713697949e13c
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gsutil/default.nix | 45 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/networking/gsutil/default.nix

diff --git a/pkgs/tools/networking/gsutil/default.nix b/pkgs/tools/networking/gsutil/default.nix
new file mode 100644
index 000000000000..70132fbf970d
--- /dev/null
+++ b/pkgs/tools/networking/gsutil/default.nix
@@ -0,0 +1,45 @@
+{stdenv, fetchurl, makeWrapper, python, pycrypto }:
+
+stdenv.mkDerivation rec {
+  name = "gsutil-${version}";
+  version = "4.6";
+
+  src = fetchurl {
+    url = "https://storage.googleapis.com/pub/gsutil.tar.gz";
+    sha256 = "1dsd00j7bg27pcxfl4mh0cszkjavzwm64hffqz6ki8amvpj1z0ds";
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  phases = "unpackPhase patchPhase checkPhase installPhase fixupPhase distPhase";
+
+  postPatch = ''
+    for i in `grep -rl "/usr/bin/env python" .`; do
+      substituteInPlace $i --replace "/usr/bin/env python" "${python}/bin/${python.executable}"
+    done
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share
+    cp -r . $out/share/gsutil
+    mkdir -p $out/bin
+    makeWrapper $out/share/gsutil/gsutil $out/bin/gsutil --prefix PYTHONPATH : "$PYTHONPATH:${pycrypto}/lib/${python.libPrefix}/site-packages"
+  '';
+
+  meta = {
+    homepage = https://developers.google.com/storage/docs/gsutil;
+    description = "Google Cloud Storage Tool";
+    longDescription=''
+      gsutil is a Python application that lets you access Google Cloud Storage from the command line.
+      You can use gsutil to do a wide range of bucket and object management tasks, including:
+
+      * Creating and deleting buckets.
+      * Uploading, downloading, and deleting objects.
+      * Listing buckets and objects.
+      * Moving, copying, and renaming objects.
+      * Editing object and bucket ACLs.
+    '';
+    maintainers = [ "Russell O'Connor <oconnorr@google.com>" ];
+    license = stdenv.lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 191a50df33cc..a4268d9cdeaf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1302,6 +1302,8 @@ let
     inherit (gnome) libsoup;
   };
 
+  gsutil = callPackage ../tools/networking/gsutil {};
+
   gt5 = callPackage ../tools/system/gt5 { };
 
   gtest = callPackage ../development/libraries/gtest {};
