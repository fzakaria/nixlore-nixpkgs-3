From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyperspace: init at 1.1.4
Date: Sun, 17 Nov 2019 14:35:17 +0000
Message-ID: <73564.patch.b155ba0ce63b@nixpkgs.nixlore.dev>
In-Reply-To: <73564@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564/commits/b155ba0ce63bfd0489eb677054910c45be6f8d2c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hyperspace/default.nix | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/misc/hyperspace/default.nix

diff --git a/pkgs/applications/misc/hyperspace/default.nix b/pkgs/applications/misc/hyperspace/default.nix
new file mode 100644
index 000000000000..f2d6295c8af2
--- /dev/null
+++ b/pkgs/applications/misc/hyperspace/default.nix
@@ -0,0 +1,61 @@
+{ stdenv, fetchurl, lib
+, autoPatchelfHook, dpkg
+, libX11, libXext, libXi, libXau, libXrender, libXft, libXmu, libSM, libXcomposite, libXfixes, libXpm
+, libXinerama, libXdamage, libICE, libXtst, libXaw, fontconfig, pango, cairo, glib, libxml2, atk, gtk3
+, gdk-pixbuf, nss, nspr, libXScrnSaver, alsa-lib, udev, libdrm, libGL, mesa
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hyperspace";
+  version = "1.1.4";
+
+  src = fetchurl {
+    url = "https://github.com/hyperspacedev/${pname}/releases/download/v${version}/${pname}_${version}_amd64.deb";
+    sha256 = "TCkMe4uxgWWSzemJfsbxKYHB2vUavhI1248t5CcsD+8=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -vx $src .
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+
+    mv ./usr/* $out/
+
+    mv ./opt/Hyperspace\ Desktop $out/share/hyperspace
+
+    mkdir -p $out/bin
+    ln -s $out/share/hyperspace/hyperspace $out/bin/hyperspace
+
+    rm -vrf $out/share/hyperspace/{libGLESv2.so,libEGL.so,swiftshader}
+
+    substituteInPlace $out/share/applications/hyperspace.desktop \
+     --replace 'Exec="/opt/Hyperspace Desktop/hyperspace"' \
+               'Exec="$out/bin/hyperspace"'
+  '';
+
+  buildInputs = [
+    stdenv.cc.cc libX11 libXext libXi libXau libXrender libXft libXmu libSM libXcomposite libXfixes libXpm
+    libXinerama libXdamage libICE libXtst libXaw fontconfig pango cairo glib libxml2 atk gtk3
+    gdk-pixbuf nss nspr libXScrnSaver alsa-lib libdrm mesa
+  ];
+
+  runtimeDependencies = [ libGL udev ];
+
+  dontBuild = true;
+  dontStrip = true;
+  dontPatchELF = true;
+
+  meta = with lib; {
+    description = "A beautiful, fluffy client for the fediverse";
+    homepage = "https://hyperspace.marquiskurt.net";
+    license = licenses.npl4;
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7186cc886971..0ad7b85db3f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25747,6 +25747,8 @@ with pkgs;
 
   hyperledger-fabric = callPackage ../tools/misc/hyperledger-fabric { };
 
+  hyperspace = callPackage ../applications/misc/hyperspace { };
+
   jackline = callPackage ../applications/networking/instant-messengers/jackline {
     ocamlPackages = ocaml-ng.ocamlPackages_4_08;
   };
