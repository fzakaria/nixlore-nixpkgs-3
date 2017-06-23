From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scyther: init at 1.1.3
Date: Fri, 23 Jun 2017 08:34:04 +0000
Message-ID: <26785.patch.6a085cd77e4e@nixpkgs.nixlore.dev>
In-Reply-To: <26785@nixpkgs.nixlore.dev>
References: <26785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26785/commits/6a085cd77e4e39221ca91b44b3f79a29626b720e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/scyther/default.nix | 63 +++++++++++++++++++++++++
 pkgs/tools/security/scyther/gui.nix     | 39 +++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 ++
 3 files changed, 106 insertions(+)
 create mode 100644 pkgs/tools/security/scyther/default.nix
 create mode 100644 pkgs/tools/security/scyther/gui.nix

diff --git a/pkgs/tools/security/scyther/default.nix b/pkgs/tools/security/scyther/default.nix
new file mode 100644
index 000000000000..41211e7caceb
--- /dev/null
+++ b/pkgs/tools/security/scyther/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, fetchFromGitHub
+, glibc
+, cmake
+, flex
+, bison
+, python2
+}:
+
+let
+  version = "1.1.3";
+in stdenv.mkDerivation rec {
+  name = "scyther-${version}";
+
+  src = fetchFromGitHub {
+    owner = "cascremers";
+    repo = "scyther";
+    rev = "v${version}";
+    sha256 = "0rb4ha5bnjxnwj4f3hciq7kyj96fhw14hqbwl5kr9cdw8q62mx0h";
+  };
+
+  preConfigure = ''
+    pushd src
+    echo "#define TAGVERSION \"${src.rev}\"" >> version.h
+    for file in *.*
+    do
+      substituteInPlace $file --replace "__inline__ " ""
+    done
+  '';
+
+  postPatch = ''
+    patchShebangs src
+  '';
+
+  dontUseCmakeBuildDir = true;
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE:STRING=Release" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp scyther-linux $out/bin/
+  '';
+
+  buildInputs = [
+    python2
+    glibc.static
+    cmake
+    flex
+    bison
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Scyther is a tool for the automatic verification of security protocols.";
+    homepage = "https://www.cs.ox.ac.uk/people/cas.cremers/scyther/";
+    maintainers = with maintainers; [ infinisil ];
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+
+  passthru = {
+    inherit version;
+  };
+
+}
diff --git a/pkgs/tools/security/scyther/gui.nix b/pkgs/tools/security/scyther/gui.nix
new file mode 100644
index 000000000000..3dad320eb9de
--- /dev/null
+++ b/pkgs/tools/security/scyther/gui.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, scyther
+, python2
+, graphviz
+}:
+
+let
+  version = scyther.version;
+  pythonEnv = python2.withPackages(ps: with ps; [ wxPython graphviz ]);
+in stdenv.mkDerivation rec {
+  name = "scyther-gui-${version}";
+
+  inherit (scyther) src;
+
+  buildInputs = [ pythonEnv ];
+
+  postPatch = ''
+    substituteInPlace gui/Scyther/FindDot.py --replace "DOTLOCATION = scanLocations()" "DOTLOCATION = '${graphviz}/bin'"
+  '';
+
+  buildPhase = "true";
+
+  installPhase = ''
+    # Install GUI files.
+    mkdir -p $out/share
+    cp -r gui $out/share/scyther
+    ln -s ${scyther}/bin/scyther-linux $out/share/scyther/scyther-linux
+
+    # Install executable
+    mkdir -p $out/bin
+    ln -s $out/share/scyther/scyther-gui.py $out/bin/scyther-gui
+
+  '';
+
+  passthru = {
+    inherit version;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2fc65da558d..46a2c2909148 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15141,6 +15141,10 @@ with pkgs;
 
   scudcloud = callPackage ../applications/networking/instant-messengers/scudcloud { };
 
+  scyther = callPackage_i686 ../tools/security/scyther { };
+
+  scyther-gui = callPackage ../tools/security/scyther/gui.nix { };
+
   shotcut = libsForQt5.callPackage ../applications/video/shotcut { };
 
   smplayer = libsForQt5.callPackage ../applications/video/smplayer { };
