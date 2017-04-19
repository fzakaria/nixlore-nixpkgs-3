From: "David Johnson" <djohnson.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Init Solo5
Date: Wed, 19 Apr 2017 22:16:29 +0000
Message-ID: <25041.patch.89014bd48d69@nixpkgs.nixlore.dev>
In-Reply-To: <25041@nixpkgs.nixlore.dev>
References: <25041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25041/commits/89014bd48d691c8914ff92697f16722a89ae854b
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/solo5/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/virtualization/solo5/default.nix

diff --git a/pkgs/applications/virtualization/solo5/default.nix b/pkgs/applications/virtualization/solo5/default.nix
new file mode 100644
index 000000000000..14ea7997d52e
--- /dev/null
+++ b/pkgs/applications/virtualization/solo5/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitHub }:
+  stdenv.mkDerivation { 
+    name = "solo5";
+    hardeningDisable = [ "stackprotector" ];
+    installPhase = ''
+      PREFIX=$out
+      BINDIR=$PREFIX/bin
+      UKVM_LIBDIR=$PREFIX/ukvm/lib/
+      UKVM_INCDIR=$PREFIX/ukvm/include
+      VIRTIO_LIBDIR=$PREFIX/virtio/lib/
+      VIRTIO_INCDIR=$PREFIX/virtio/include
+
+      #virtio install
+      mkdir -p $VIRTIO_INCDIR $VIRTIO_LIBDIR
+      cp kernel/solo5.h $VIRTIO_INCDIR/solo5.h
+      mkdir -p $VIRTIO_INCDIR/host
+      cp -R include-host/. $VIRTIO_INCDIR/host
+      cp kernel/virtio/solo5.o kernel/virtio/solo5.lds $VIRTIO_LIBDIR
+      mkdir -p $BINDIR
+      cp tools/mkimage/solo5-mkimage.sh $BINDIR/solo5-mkimage
+      cp tools/run/solo5-run-virtio.sh $BINDIR/solo5-run-virtio
+
+      #ukvm install
+      mkdir -p $UKVM_INCDIR $UKVM_LIBDIR
+      cp kernel/solo5.h $UKVM_INCDIR/solo5.h
+      cp ukvm/ukvm.h $UKVM_INCDIR/ukvm.h
+      mkdir -p $UKVM_INCDIR/host
+      cp -R include-host/. $UKVM_INCDIR/host
+      cp kernel/ukvm/solo5.o kernel/ukvm/solo5.lds $UKVM_LIBDIR
+      mkdir -p $BINDIR
+      mkdir -p $UKVM_LIBDIR/src
+      cp -R ukvm $UKVM_LIBDIR/src
+      cp ukvm/ukvm-configure $BINDIR
+    '';
+    src = fetchFromGitHub { 
+      owner = "Solo5";
+      repo = "solo5";
+      rev = "93a7a311efeb04cd09911e1914e8078faa794801";
+      sha256 = "049ydxnk32ag4id43k21l49dgdky6gaahydvsb1ms4f18n5g1axg";
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 690ca4c0bd43..2da497752cb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3989,6 +3989,8 @@ with pkgs;
 
   softhsm = callPackage ../tools/security/softhsm { };
 
+  solo5 = callPackage ../applications/virtualization/solo5 { };
+
   solr = callPackage ../servers/search/solr { };
 
   solvespace = callPackage ../applications/graphics/solvespace { };
