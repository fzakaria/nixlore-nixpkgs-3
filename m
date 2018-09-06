From: "Roger Qiu" <roger.qiu@polyhack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnaf-loader: init at 2018-08-28
Date: Thu, 06 Sep 2018 08:21:58 +0000
Message-ID: <46139.patch.8ee2cff3a207@nixpkgs.nixlore.dev>
In-Reply-To: <46139@nixpkgs.nixlore.dev>
References: <46139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46139/commits/8ee2cff3a207910a22364e235aa39513605ac156
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gnaf-loader/default.nix | 50 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/tools/misc/gnaf-loader/default.nix

diff --git a/pkgs/tools/misc/gnaf-loader/default.nix b/pkgs/tools/misc/gnaf-loader/default.nix
new file mode 100644
index 000000000000..7ff653fca4e0
--- /dev/null
+++ b/pkgs/tools/misc/gnaf-loader/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchFromGitHub, makeWrapper, postgis, python3Packages, gnused }:
+
+stdenv.mkDerivation {
+  name = "gnaf-loader-2018-09-10";
+
+  src = fetchFromGitHub {
+    owner = "minus34";
+    repo = "gnaf-loader";
+    rev = "8561cae34fad996cdbbe24189bc5cd3c4da29955";
+    sha256 = "1g1r1d0jz7as29hlamg9rdj8nh5hyq00haplppbvlz7a85wk4i1x";
+  };
+
+  nativeBuildInputs = [ makeWrapper gnused ];
+
+  buildInputs = with python3Packages; [ psycopg2 ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv load-gnaf.py $out
+    mv psma.py $out
+    mv postgres-scripts $out
+    sed \
+      -i \
+      '1s;^;#!/usr/bin/env python\n;' \
+      $out/load-gnaf.py
+    chmod u+x,g+x,o+x $out/load-gnaf.py
+    makeWrapper \
+      $out/load-gnaf.py \
+      $out/bin/load-gnaf.py \
+      --set PYTHONPATH "$PYTHONPATH" \
+      --set PATH '${stdenv.lib.makeBinPath [ postgis ]}'
+  '';
+
+  postFixup = ''
+    sed \
+      --regexp-extended \
+      --in-place \
+      's!log_file = .*!log_file = "./load-gnaf.log"!' \
+      $out/load-gnaf.py
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/minus34/gnaf-loader;
+    description = "A quick way to get started with PSMA's open GNAF & Admin Boundaries";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cmcdragonkai ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26409db6d01d..15136a438517 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2776,6 +2776,8 @@ with pkgs;
 
   gmvault = callPackage ../tools/networking/gmvault { };
 
+  gnaf-loader = callPackage ../tools/misc/gnaf-loader { };
+
   gnash = callPackage ../misc/gnash { };
 
   gnaural = callPackage ../applications/audio/gnaural {
