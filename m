From: "Voob of Doom" <vod@njk.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxing-cpp: init at git-20180320
Date: Fri, 25 Jan 2019 11:45:58 +0000
Message-ID: <54572.patch.ff84ef3305a6@nixpkgs.nixlore.dev>
In-Reply-To: <54572@nixpkgs.nixlore.dev>
References: <54572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54572/commits/ff84ef3305a604e18c55064ff2dc32b3484793ee
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This port takes considerably less space in nix store,
usecases: containers, squashfs, iso images
---
 maintainers/maintainer-list.nix           |  5 +++++
 pkgs/tools/graphics/zxing-cpp/default.nix | 25 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/graphics/zxing-cpp/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2d6b6e9597cf..924c3366eba7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5133,4 +5133,9 @@
     github = "mredaelli";
     name = "Massimo Redaelli";
   };
+  voobscout = {
+    email = "nixpkgs@njk.li";
+    github = "voobscout";
+    name = "Alex Lee";
+  };
 }
diff --git a/pkgs/tools/graphics/zxing-cpp/default.nix b/pkgs/tools/graphics/zxing-cpp/default.nix
new file mode 100644
index 000000000000..e6831861663e
--- /dev/null
+++ b/pkgs/tools/graphics/zxing-cpp/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchFromGitHub, pkgconfig, cmake, makeWrapper }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  version = "20180320";
+  name = "zxing-cpp-${version}";
+
+  src = fetchFromGitHub {
+    owner = "glassechidna";
+    repo = "zxing-cpp";
+    rev = "5aad4744a3763d814df98a18886979893e638274";
+    sha256 = "07xshbh656a26bi8bii6ffw3fahnfj6755f6ybmmmplk55xxnlg8";
+  };
+
+  nativeBuildInputs = [ pkgconfig cmake makeWrapper ];
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/glassechidna/zxing-cpp;
+    description = "Unofficial C++ Port of Java ZXing library";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ voobscout ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index efe9dbd2e629..7ca076015722 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6549,6 +6549,8 @@ in
 
   zxing = callPackage ../tools/graphics/zxing {};
 
+  zxing-cpp = callPackage ../tools/graphics/zxing-cpp {};
+
 
   ### SHELLS
 
