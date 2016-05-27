From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Remove bittornado
Date: Fri, 27 May 2016 19:31:42 +0000
Message-ID: <15764.patch.63b73234029d@nixpkgs.nixlore.dev>
In-Reply-To: <15764@nixpkgs.nixlore.dev>
References: <15764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15764/commits/63b73234029df4e31d9a4c0788ce59847422e0eb
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package is broken. Won't work with wxPython30, and wheel produced with
buildPythonPackage cannot be installed either.
---
 .../networking/p2p/bit-tornado/default.nix    | 24 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 26 deletions(-)
 delete mode 100644 pkgs/tools/networking/p2p/bit-tornado/default.nix

diff --git a/pkgs/tools/networking/p2p/bit-tornado/default.nix b/pkgs/tools/networking/p2p/bit-tornado/default.nix
deleted file mode 100644
index 92458b3d1459..000000000000
--- a/pkgs/tools/networking/p2p/bit-tornado/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv,fetchurl,python, wxPython, makeWrapper }:
-stdenv.mkDerivation {
-  name = "bit-tornado-0.3.18";
-
-  src = fetchurl {
-    url = http://download2.bittornado.com/download/BitTornado-0.3.18.tar.gz;
-    sha256 = "1q6rapidnizy8wawasirgyjl9s4lrm7mm740mc5q5sdjyl5svrnr";
-  };
-
-  buildInputs = [ python wxPython makeWrapper ];
-
-  buildPhase = '' '';
-  installPhase = ''
-    python setup.py install --prefix=$out ;
-    for i in $(cd $out/bin && ls); do
-        wrapProgram $out/bin/$i \
-            --prefix PYTHONPATH : "$(toPythonPath $out):$PYTHONPATH" 
-    done
-  '';
-
-  meta = {
-    description = "Bittorrent client with IPv6 support";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5143e4a319d0..52e4f97e4c19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -933,8 +933,6 @@ in
     inherit (strategoPackages016) strategoxt sdf;
   };
 
-  bittornado = callPackage ../tools/networking/p2p/bit-tornado { };
-
   blueman = callPackage ../tools/bluetooth/blueman {
     inherit (gnome3) dconf gsettings_desktop_schemas;
     withPulseAudio = config.pulseaudio or true;
