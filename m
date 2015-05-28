From: =?utf-8?q?Ragnar_Dahl=C3=A9n?= <r.dahlen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azul-zulu: New package
Date: Thu, 28 May 2015 15:03:57 +0000
Message-ID: <8041.patch.94f83d505914@nixpkgs.nixlore.dev>
In-Reply-To: <8041@nixpkgs.nixlore.dev>
References: <8041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8041/commits/94f83d505914ef7979490f4ebea10a2131ef988a
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/azul-zulu/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/compilers/azul-zulu/default.nix

diff --git a/pkgs/development/compilers/azul-zulu/default.nix b/pkgs/development/compilers/azul-zulu/default.nix
new file mode 100644
index 000000000000..2b2f6e18b000
--- /dev/null
+++ b/pkgs/development/compilers/azul-zulu/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl, unzip, glibc }:
+
+let
+  openjdkVersion = "8";
+  openjdkUpdate = "45";
+  zuluMajorVersion = "8.7";
+  zuluMinorVersion = "0.5";
+in
+
+stdenv.mkDerivation rec {
+  name = "azul-zulu";
+  version = "1.${openjdkVersion}.0_${openjdkUpdate}-${zuluMajorVersion}.${zuluMinorVersion}";
+
+  src = fetchurl {
+    url = "http://cdn.azulsystems.com/zulu/2015-04-${zuluMajorVersion}-bin/zulu${version}-x86lx64.zip";
+    sha256 = "04cngsbflv65js5drmqfwgvi2ld62v6dwvg8mm3azm5z2d71r86w";
+    curlOpts = "--referer http://www.azulsystems.com/products/zulu/downloads";
+  };
+
+  buildInputs = [ unzip ];
+
+  preFixup = ''
+    for p in $out/bin\/*; do
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        $p
+    done
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R bin lib man $out
+    cp -R jre $out
+  '';
+  
+}
+  
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9936330936c2..fe8ebf7b55e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3379,6 +3379,8 @@ let
 
   avra = callPackage ../development/compilers/avra { };
 
+  azulZulu = callPackage ../development/compilers/azul-zulu { };
+
   bigloo = callPackage ../development/compilers/bigloo { };
 
   fetchegg = callPackage ../build-support/fetchegg { };
