From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hfsutils: init at 3.2.6-14
Date: Fri, 17 Jan 2020 05:10:08 +0000
Message-ID: <77866.patch.a23dd5062040@nixpkgs.nixlore.dev>
In-Reply-To: <77866@nixpkgs.nixlore.dev>
References: <77866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77866/commits/a23dd506204030a84e3c6e5b028cfd5b370ec356
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* init at 3.2.6-14.  "-14" is debian patchset used.
* touch timestamp files to avoid autoconf
  after patches, which is good because that fails.
  (patches fix the generated files too so all good)
* hfsutils: fix installation commands, fix build
---
 pkgs/tools/filesystems/hfsutils/default.nix | 52 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/filesystems/hfsutils/default.nix

diff --git a/pkgs/tools/filesystems/hfsutils/default.nix b/pkgs/tools/filesystems/hfsutils/default.nix
new file mode 100644
index 000000000000..bac439d1236a
--- /dev/null
+++ b/pkgs/tools/filesystems/hfsutils/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "hfsutils";
+  baseversion = "3.2.6";
+  version = "${baseversion}-14";
+
+  srcs = [
+    # Actual source
+    (fetchurl {
+      name = "${pname}-${baseversion}.tar.gz";
+      urls = [
+        "ftp://ftp.mars.org/pub/hfs/${pname}-${baseversion}.tar.gz"
+        "http://deb.debian.org/debian/pool/main/h/${pname}/${pname}_${baseversion}.orig.tar.gz"
+      ];
+      sha256 = "0h4q51bjj5dvsmc2xx1l7ydii9jmfq5y066zkkn21fajsbb257dw";
+    })
+
+    # Debian packaging files, for the patches
+    (fetchurl {
+      name = "patches-${baseversion}.tar.xz";
+      url = "http://deb.debian.org/debian/pool/main/h/${pname}/${pname}_${version}.debian.tar.xz";
+      sha256 = "1b67vfcf679yk8yp1msyzsjfswpqh8mllkcrgbiy7l7a9ynvsp45";
+    })
+  ];
+
+  sourceRoot = "${pname}-${baseversion}";
+
+  # Apply patches from debian
+  prePatch = ''
+    for p in $(cat ../debian/patches/series); do
+      patches+=" ../debian/patches/$p"
+    done
+  '';
+
+  postPatch = ''
+    touch .stamp/*
+
+    substituteInPlace Makefile.in \
+      --replace '"$(BINDEST)/."' \
+                '-Dt "$(BINDEST)"' \
+      --replace '"$(MANDEST)' \
+                '-DT "$(MANDEST)'
+  '';
+
+  meta = with stdenv.lib; {
+    description = "HFS utilities";
+    maintainers = with maintainers; [ dtzWill ];
+    license = licenses.gpl2Plus;
+    homepage = "https://www.mars.org/home/rob/proj/hfs";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c7afb8021a7..c7c100006d1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4008,6 +4008,8 @@ in
 
   hfsprogs = callPackage ../tools/filesystems/hfsprogs { };
 
+  hfsutils = callPackage ../tools/filesystems/hfsutils { };
+
   highlight = callPackage ../tools/text/highlight ({
     lua = lua5;
   });
