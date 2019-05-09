From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] scopes: init
Date: Thu, 09 May 2019 20:20:27 +0000
Message-ID: <61209.patch.2e7b28b52628@nixpkgs.nixlore.dev>
In-Reply-To: <61209@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209/commits/2e7b28b52628a356eab1572f3002dec4cb2e7c71
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scopes/default.nix | 76 +++++++++++++++++++
 .../libraries/spirv-cross/default.nix         | 20 +++++
 pkgs/development/tools/misc/genie/default.nix | 36 +++++++++
 .../tools/misc/genie/setup-hook.sh            | 16 ++++
 .../development/tools/spirv-tools/default.nix |  2 +-
 pkgs/top-level/all-packages.nix               | 14 ++++
 6 files changed, 163 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/scopes/default.nix
 create mode 100644 pkgs/development/libraries/spirv-cross/default.nix
 create mode 100644 pkgs/development/tools/misc/genie/default.nix
 create mode 100644 pkgs/development/tools/misc/genie/setup-hook.sh

diff --git a/pkgs/development/compilers/scopes/default.nix b/pkgs/development/compilers/scopes/default.nix
new file mode 100644
index 000000000000..85278d45d8a4
--- /dev/null
+++ b/pkgs/development/compilers/scopes/default.nix
@@ -0,0 +1,76 @@
+{ stdenv
+, substituteAll
+, fetchFromBitbucket
+, fetchpatch
+, llvm
+, clang
+, clang-unwrapped
+, genie
+, spirv-tools
+, spirv-cross
+, libch
+, clangh
+}:
+stdenv.mkDerivation rec {
+  pname = "scopes";
+  version = "unstable-2019-05-09";
+
+  src = fetchFromBitbucket {
+    owner = "duangle";
+    repo = "scopes";
+    rev = "3c5fd78";
+    sha256 = "1im9lm0j4j4d797mwn97zfsfh91rls1arw52filzdi3wlq4zgxfi";
+  };
+
+  nativeBuildInputs = [ genie spirv-tools spirv-cross ];
+
+  buildInputs = [ llvm clang-unwrapped ];
+
+  patches = [
+    (fetchpatch {
+      url = https://bitbucket.org/jacereda/scopes/commits/8fc13cdd237565fccc0a6c73edbefbf634ffd555/raw;
+      sha256 = "0g3qsgjcilcr41x0rliccrbimric2pffax85vc46acs4sz4k51ci";
+    })
+    (fetchpatch {
+      url = https://bitbucket.org/jacereda/scopes/commits/8b05b40e2f2fbf0a670eb40028f71d47da720fe2/raw;
+      sha256 = "0x2chlw3z5i0mrd85qbmbbhclh9j7xhy55a0igrzvhmcyx2yaqd8";
+    })
+    (substituteAll {
+      name = "nixpkgs-patches.patch";
+      src = fetchpatch {
+        url = https://bitbucket.org/jacereda/scopes/commits/45eb6d3dca6b361da19736a42e02d4317032ef8d/raw;
+        sha256 = "1h94n92b6biacbvni2ygqcpdyc8sqr4w3mk7clyijkbhziriphkh";
+      };
+      inherit clang llvm clangh libch;
+    })
+  ];
+
+  makefile = "Makefile";
+
+  makeFlags = "-C build config=release";
+
+  installPhase = ''
+    install -d $out/bin
+    install -d $out/lib
+    cp bin/scopes $out/bin
+    cp bin/lib* $out/lib
+    cp -R lib/* $out/lib/
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+    install_name_tool -change @executable_path/libscopesrt.dylib $out/lib/libscopesrt.dylib $out/bin/scopes
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    export HOME=$TMPDIR
+    $out/bin/scopes testing/test_all.sc
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Retargetable programming language & infrastructure";
+    homepage = http://scopes.rocks;
+    license = stdenv.lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/libraries/spirv-cross/default.nix b/pkgs/development/libraries/spirv-cross/default.nix
new file mode 100644
index 000000000000..75623fd7b172
--- /dev/null
+++ b/pkgs/development/libraries/spirv-cross/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchFromGitHub, cmake }:
+stdenv.mkDerivation rec {
+  name = "spirv-cross-${version}";
+  version = "2019-04-26";
+
+  src = fetchFromGitHub {
+    owner = "KhronosGroup";
+    repo = "SPIRV-Cross";
+    rev = "${version}";
+    sha256 = "0vd5cib03qrxwbb82rrqvffz70b3w5ml7jf5nx63zj4b89hhl1rc";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "Parse and convert SPIR-V to other shader languages";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/development/tools/misc/genie/default.nix b/pkgs/development/tools/misc/genie/default.nix
new file mode 100644
index 000000000000..68f743bdd78a
--- /dev/null
+++ b/pkgs/development/tools/misc/genie/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, fetchFromGitHub
+, CoreServices
+, writeText
+}:
+
+stdenv.mkDerivation {
+  pname = "genie";
+  version = "1023";
+
+    src = fetchFromGitHub {
+      owner = "bkaradzic";
+      repo = "GENie";
+      rev = "2760390c8bdfc9105c614da145a6fabfb4f36676";
+      sha256 = "1y1pipj1mihzhgavfmyz47nnq1zn4d4zhv0zf10m1qccg00zh541";
+    };
+
+    preConfigure = ''
+      substituteInPlace build/gmake.darwin/genie.make --replace gcc cc
+    '';
+
+    installPhase = ''
+      install -d $out/bin
+    	cp bin/*/genie $out/bin
+    '';
+
+    buildInputs = stdenv.lib.optional stdenv.isDarwin CoreServices;
+
+    setupHook = ./setup-hook.sh;
+
+    meta = with stdenv.lib; {
+      description = "Project generator tool";
+      homepage = "https://github.com/bkaradzic/GENie";
+      license = licenses.bsd3;
+    };
+}
diff --git a/pkgs/development/tools/misc/genie/setup-hook.sh b/pkgs/development/tools/misc/genie/setup-hook.sh
new file mode 100644
index 000000000000..4f69a19dac93
--- /dev/null
+++ b/pkgs/development/tools/misc/genie/setup-hook.sh
@@ -0,0 +1,16 @@
+genieConfigurePhase() {
+    runHook preConfigure
+
+    local flagsArray=(
+        $genieFlags ${genieFlagsArray[@]}
+        gmake
+    )
+
+    echoCmd 'configure flags' "${flagsArray[@]}"
+    genie "${flagsArray[@]}"
+    runHook postConfigure
+}
+
+if [ -z "$configurePhase" ]; then
+    configurePhase=genieConfigurePhase
+fi
diff --git a/pkgs/development/tools/spirv-tools/default.nix b/pkgs/development/tools/spirv-tools/default.nix
index c9df2703daa5..b121d1b7ddd7 100644
--- a/pkgs/development/tools/spirv-tools/default.nix
+++ b/pkgs/development/tools/spirv-tools/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
     description = "The SPIR-V Tools project provides an API and commands for processing SPIR-V modules";
     license = licenses.asl20;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.ralith ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4feeebeb0fdb..7a31ac10970a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7922,6 +7922,15 @@ in
   scalafix = callPackage ../development/tools/scalafix { };
   scalafmt = callPackage ../development/tools/scalafmt { };
 
+  scopes = callPackage ../development/compilers/scopes {
+    inherit (llvmPackages_8) llvm stdenv clang-unwrapped clang;
+    libch =
+      let pkg = with llvmPackages_8.stdenv.cc;
+        if stdenv.isDarwin then libc else libc.dev;
+        in "${pkg}/include";
+    clangh = "${llvmPackages_8.clang-unwrapped}/lib/clang/8.0.0/include";
+  };
+
   sdcc = callPackage ../development/compilers/sdcc {
     gputils = null;
   };
@@ -9092,6 +9101,10 @@ in
     inherit (xorg) libX11 libXext libXi libXtst;
   };
 
+  genie = callPackage ../development/tools/misc/genie {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
+
   github-release = callPackage ../development/tools/github/github-release { };
 
   global = callPackage ../development/tools/misc/global { };
@@ -9533,6 +9546,7 @@ in
 
   spin = callPackage ../development/tools/analysis/spin { };
 
+  spirv-cross = callPackage ../development/libraries/spirv-cross { };
   spirv-headers = callPackage ../development/libraries/spirv-headers { };
   spirv-tools = callPackage ../development/tools/spirv-tools { };
 
