From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] dce: init at 1.10
Date: Wed, 30 May 2018 17:07:34 +0000
Message-ID: <41264.patch.4ad5139420b0@nixpkgs.nixlore.dev>
In-Reply-To: <41264@nixpkgs.nixlore.dev>
References: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264/commits/4ad5139420b0fd9d7140063b1bf3f57d084c4b1a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/networking/ns3/dce.nix  | 101 ++++++++++++++++++
 .../science/networking/ns3/default.nix        |   4 +-
 pkgs/top-level/all-packages.nix               |   6 ++
 3 files changed, 109 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/development/libraries/science/networking/ns3/dce.nix

diff --git a/pkgs/development/libraries/science/networking/ns3/dce.nix b/pkgs/development/libraries/science/networking/ns3/dce.nix
new file mode 100755
index 000000000000..9d66bc4f684a
--- /dev/null
+++ b/pkgs/development/libraries/science/networking/ns3/dce.nix
@@ -0,0 +1,101 @@
+# some dependencies need to be patched
+# http://code.nsnam.org/bake/file/c502b48053dc/bakeconf.xml
+{ stdenv, fetchFromGitHub, autoreconfHook, libtool, intltool, pkgconfig
+, ns-3, gcc
+, castxml ? null
+# hidden dependency of waf
+, ncurses
+, python
+, lib
+, fetchurl
+, withManual ? false
+, withQuagga ? false
+, withExamples ? false, openssl ? null, ccnd ? null, iperf2 ? null
+# shall we generate bindings
+, pythonSupport ? false
+, ...
+}:
+
+let
+  dce-version = "1.10";
+  modules = [ "core" "network" "internet" "point-to-point" "fd-net-device"
+  "point-to-point-layout" "netanim" "tap-bridge" "mobility" "flow-monitor"]
+  ++ lib.optionals withQuagga [ "internet-apps" ]
+  ;
+
+  ns3forDce = ns-3.override( { inherit modules python; });
+  pythonEnv = python.withPackages(ps:
+    stdenv.lib.optional withManual ps.sphinx
+    ++ lib.optionals pythonSupport (with ps;[ pybindgen pygccxml ])
+  );
+
+  dce = stdenv.mkDerivation rec {
+    name    = "${pname}-${version}";
+    pname   = "direct-code-execution";
+    version = dce-version;
+
+    outputs = [ "out" ] ++ lib.optional pythonSupport "py";
+
+    # with other modules
+    srcs = [
+      /home/teto/dce
+      # (fetchFromGitHub {
+      #   owner  = "direct-code-execution";
+      #   repo   = "ns-3-dce";
+      #   rev    = "dce-${version}";
+      #   sha256 = "0f2g47mql8jjzn2q6lm0cbb5fv62sdqafdvx5g8s3lqri1sca14n";
+      #   name   = "dce";
+      # })
+    ]
+    ++ lib.optional withQuagga (fetchFromGitHub {
+      owner  = "direct-code-execution";
+      repo   = "ns-3-dce-quagga";
+      rev    = "dce-${dce-version}";
+      sha256 = "1bbb1v33mv1p8isiggg9qg3a8hs0yq5s1dqz22lbdx55jrdxm7rb";
+      name   = "dce-quagga";
+    })
+    ;
+
+    postUnpack = lib.optionalString withQuagga ''
+      # mv won't work :'(
+      cp -R dce-quagga/ ${sourceRoot}/myscripts
+    '';
+
+    sourceRoot = "dce";
+
+    buildInputs = [ ns3forDce gcc pythonEnv ]
+      ++ lib.optionals pythonSupport [ castxml ncurses ]
+      ++ lib.optionals withExamples [ openssl ]
+      ;
+
+    nativeBuildInputs = [ pkgconfig ];
+
+    doCheck = false;
+
+    patchPhase = ''
+      patchShebangs test.py
+    '';
+
+
+    configureScript = "${pythonEnv.interpreter} ./waf configure";
+
+    configureFlags = with stdenv.lib; [
+      "--with-ns3=${ns3forDce}"
+      # is it really needed ?
+      "--with-python=${pythonEnv.interpreter}"
+    ]
+    ++ lib.optional (!withExamples) "--disable-examples"
+    ++ lib.optional (!doCheck) "--disable-tests"
+    ;
+
+    hardeningDisable = [ "all" ];
+
+    meta = {
+      homepage = https://www.nsnam.org/overview/projects/direct-code-execution;
+      license = stdenv.lib.licenses.gpl3;
+      description = "Run real applications/network stacks in the simulator ns-3";
+      platforms = with stdenv.lib.platforms; unix;
+    };
+  };
+in
+  dce
diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
index 632380328db1..097e5b6f8841 100644
--- a/pkgs/development/libraries/science/networking/ns3/default.nix
+++ b/pkgs/development/libraries/science/networking/ns3/default.nix
@@ -62,14 +62,14 @@ stdenv.mkDerivation rec {
     patchShebangs doc/ns3_html_theme/get_version.sh
   '';
 
-  configureScript = "${python.interpreter} ./waf configure";
+  configureScript = "${pythonEnv.interpreter} ./waf configure";
 
   configureFlags = with stdenv.lib; [
       "--enable-modules=${stdenv.lib.concatStringsSep "," modules}"
       "--with-python=${pythonEnv.interpreter}"
   ]
   ++ optional (build_profile != null) "--build-profile=${build_profile}"
-  ++ optional generateBindings [  ]
+  ++ optional generateBindings "--apiscan=all"
   ++ optional withExamples " --enable-examples "
   ++ optional doCheck " --enable-tests "
   ;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91e78f8d28ea..77de52c22a24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21763,6 +21763,12 @@ with pkgs;
 
   cernlib = callPackage ../development/libraries/physics/cernlib { };
 
+  dce = callPackage ../development/libraries/science/networking/ns3/dce.nix {
+    # python=python3;
+  };
+
+  dce-quagga = dce.override { withQuagga = true; };
+
   g4py = callPackage ../development/libraries/physics/geant4/g4py { };
 
   hepmc = callPackage ../development/libraries/physics/hepmc { };
