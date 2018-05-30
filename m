From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] fetching fixes from my nixos-unstable
Date: Wed, 30 May 2018 17:07:44 +0000
Message-ID: <41264.patch.a2abcc092043@nixpkgs.nixlore.dev>
In-Reply-To: <41264@nixpkgs.nixlore.dev>
References: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264/commits/a2abcc09204340da5785d86c4f6908c7f3e0153b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/networking/ns3/dce.nix  | 25 +++++++++-------
 .../science/networking/ns3/default.nix        | 30 +++++++++++--------
 2 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/libraries/science/networking/ns3/dce.nix b/pkgs/development/libraries/science/networking/ns3/dce.nix
index 9d66bc4f684a..12ea7b6c844e 100755
--- a/pkgs/development/libraries/science/networking/ns3/dce.nix
+++ b/pkgs/development/libraries/science/networking/ns3/dce.nix
@@ -70,26 +70,31 @@ let
 
     nativeBuildInputs = [ pkgconfig ];
 
-    doCheck = false;
+    doCheck = true;
 
     patchPhase = ''
       patchShebangs test.py
     '';
+    configurePhase = ''
+      runHook preConfigure
 
+      ${pythonEnv.interpreter} ./waf configure --prefix=$out \
+      --with-ns3=${ns3forDce} --with-python=${pythonEnv.interpreter} \
+        ${stdenv.lib.optionalString (!withExamples) "--disable-examples "} ${stdenv.lib.optionalString (!doCheck) " --disable-tests" };
 
-    configureScript = "${pythonEnv.interpreter} ./waf configure";
+      runHook postConfigure
+    '';
 
-    configureFlags = with stdenv.lib; [
-      "--with-ns3=${ns3forDce}"
-      # is it really needed ?
-      "--with-python=${pythonEnv.interpreter}"
-    ]
-    ++ lib.optional (!withExamples) "--disable-examples"
-    ++ lib.optional (!doCheck) "--disable-tests"
-    ;
+    buildPhase=''
+      ${pythonEnv.interpreter} ./waf build
+    '';
 
     hardeningDisable = [ "all" ];
 
+    # shellHook= stdenv.lib.optionalString withExamples ''
+    #   export DCE_PATH=${iperf-dce}/bin
+    # '';
+
     meta = {
       homepage = https://www.nsnam.org/overview/projects/direct-code-execution;
       license = stdenv.lib.licenses.gpl3;
diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
index 537fdbf9f0bb..50a5c8c6d165 100644
--- a/pkgs/development/libraries/science/networking/ns3/default.nix
+++ b/pkgs/development/libraries/science/networking/ns3/default.nix
@@ -21,8 +21,7 @@
 , dia, tetex ? null, ghostscript ? null, texlive ? null
 
 # generates python bindings
-# TODO turn false afterwards
-, pythonSupport ? true, ncurses ? null
+, pythonSupport ? false, ncurses ? null
 
 # All modules can be enabled by choosing 'all_modules'.
 # we include here the DCE mandatory ones
@@ -40,7 +39,7 @@ in
 stdenv.mkDerivation rec {
 
   name = "ns-3.${version}";
-  version = "28";
+  version = "29";
 
   # the all in one https://www.nsnam.org/release/ns-allinone-3.27.tar.bz2;
   # fetches everything (netanim, etc), this package focuses on ns3-core
@@ -48,21 +47,17 @@ stdenv.mkDerivation rec {
     owner  = "nsnam";
     repo   = "ns-3-dev-git";
     rev    = name;
-    sha256 = "17kzfjpgw2mvyx1c9bxccnvw67jpk09fxmcnlkqx9xisk10qnhng";
+    sha256 = "17h5qm9y0qp24ggajyz4shck3ngrc1j5c3amcimz2kfhqw5k50xs";
   };
 
+  outputs = [ "out" ] ++ lib.optional pythonSupport "py";
+
   # ncurses is a hidden dependency of waf when checking python
   buildInputs = lib.optionals pythonSupport [ castxml ncurses ]
-    ++ stdenv.lib.optional enableDoxygen [ doxygen graphviz imagemagick ]
-    ++ stdenv.lib.optional withManual [ dia tetex ghostscript texlive.combined.scheme-medium ];
-
-  propagatedBuildInputs = [
-    # stdenv.cc ?
-    pythonEnv
-    # llvmPackages.libcxx
-  ];
-
+    ++ lib.optional enableDoxygen [ doxygen graphviz imagemagick ]
+    ++ lib.optional withManual [ dia tetex ghostscript texlive.combined.scheme-medium ];
 
+  propagatedBuildInputs = [ gcc6 pythonEnv ];
 
   postPatch = ''
     patchShebangs ./waf
@@ -94,6 +89,15 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  postInstall = ''
+    set -x
+    echo $PWD
+    moveToOutput "${pythonEnv.libPrefix}" "$py"
+    set +x
+
+    # mv "${pythonEnv.libPrefix}" "$py"
+  '';
+
   # we need to specify the proper interpreter else ns3 can check against a
   # different version even though we
   checkPhase =  ''
