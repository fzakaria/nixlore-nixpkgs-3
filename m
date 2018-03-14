From: "Roosembert Palacios" <roosembert.palacios@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] limesuite: init at 17.12.0
Date: Wed, 14 Mar 2018 20:13:49 +0000
Message-ID: <37020.patch.c26a464651bc@nixpkgs.nixlore.dev>
In-Reply-To: <37020@nixpkgs.nixlore.dev>
References: <37020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37020/commits/c26a464651bc2a58c3d027eec0eed871f227bdbe
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Roosembert Palacios <roosembert.palacios@epfl.ch>
---
 pkgs/applications/misc/limesuite/default.nix | 28 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/misc/limesuite/default.nix

diff --git a/pkgs/applications/misc/limesuite/default.nix b/pkgs/applications/misc/limesuite/default.nix
new file mode 100644
index 000000000000..10cdc3574626
--- /dev/null
+++ b/pkgs/applications/misc/limesuite/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl, libusb, cmake, wxGTK30, mesa, libX11, soapysdr, sqlite, doxygen, gnuplot ? null }:
+
+stdenv.mkDerivation rec {
+  version = "17.12.0";
+  name = "LimeSuite-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/myriadrf/LimeSuite/archive/v${version}.tar.gz";
+    sha256 = "0fiadrkz5rh1yngjw6q6mg55k375pvp4ba9fkj3x8h3wh9ym32i6";
+  };
+
+  buildInputs = [ libusb cmake wxGTK30 mesa libX11 soapysdr sqlite doxygen gnuplot ];
+
+  configurePhase = ''
+    mkdir -p build
+    pushd build
+
+    cmake .. -DCMAKE_INSTALL_PREFIX=$out -DCMAKE_BUILD_TYPE=Release -DENABLE_STREAM_UNITE=ON
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Driver and GUI for LMS7002M-based SDR platforms";
+    homepage = https://myriadrf.org/projects/lime-suite/;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ roosemberth ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da6498f3df5d..9aeb7be89aea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20899,6 +20899,8 @@ with pkgs;
 
   httraqt = libsForQt5.callPackage ../tools/backup/httrack/qt.nix { };
 
+  limesuite = callPackage ../applications/misc/limesuite { };
+
   mg = callPackage ../applications/editors/mg { };
 
   mpvc = callPackage ../applications/misc/mpvc { };
