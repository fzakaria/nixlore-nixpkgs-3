From: "Joel Moberg" <joel.moberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] airwave: init at 1.2.1
Date: Tue, 22 Sep 2015 22:01:30 +0000
Message-ID: <10006.patch.32d79dae92e6@nixpkgs.nixlore.dev>
In-Reply-To: <10006@nixpkgs.nixlore.dev>
References: <10006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10006/commits/32d79dae92e63219ee9581e42a773f402373528c
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/airwave/default.nix | 44 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/audio/airwave/default.nix

diff --git a/pkgs/applications/audio/airwave/default.nix b/pkgs/applications/audio/airwave/default.nix
new file mode 100644
index 000000000000..2db62069c0c3
--- /dev/null
+++ b/pkgs/applications/audio/airwave/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchurl, pkgs, callPackage, vstsdk, gnused }:
+
+let
+  wine32 = 
+      (callPackage ../../../misc/emulators/wine {
+          wineRelease = "unstable";
+          wineBuild = "wine32";
+      });
+  wine64 = 
+      (callPackage ../../../misc/emulators/wine {
+          wineRelease = "unstable";
+          wineBuild = "wine64";
+      });
+in
+stdenv.mkDerivation rec {
+  name = "airwave-${version}";
+  version = "1.2.1";
+  src = fetchurl {
+    url = "https://github.com/phantom-code/airwave/archive/${version}.tar.gz";
+    sha256 = "1smwaggqk3aim9mknf7ahm4zpsrgqn8j18ivwyflnhvhpdrahqh6";
+  };
+  cmakeFlags = [ "-DVSTSDK_PATH=${vstsdk}" ];
+  # Fixes linking error for airwave-host-64:
+  preBuild = ''
+    ${gnused}/bin/sed -i src/host/CMakeFiles/airwave-host-64.dir/link.txt \
+      -e "s#wineg++#${wine64}/bin/wineg++#"
+  '';
+  buildInputs = with pkgs; [ 
+      cmake 
+      file
+      gcc_multi
+      glibc_multi
+      qt5Full
+      wine32
+      wine64
+      x11
+  ];
+  meta = with stdenv.lib; {
+    homepage = https://github.com/phantom-code/airwave;
+    description = "WINE-based VST bridge";
+    license = licenses.mit;
+    maintainers = [ maintainers.joelmo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f53410f81a49..abda733bc7f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -531,6 +531,8 @@ let
   aircrackng = callPackage ../tools/networking/aircrack-ng { };
 
   airfield = callPackage ../tools/networking/airfield { };
+  
+  airwave = callPackage ../applications/audio/airwave {};
 
   analog = callPackage ../tools/admin/analog {};
 
