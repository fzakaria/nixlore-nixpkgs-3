From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steamPackages.steam-udev: init at 1.0.0.56
Date: Thu, 27 Sep 2018 23:15:47 +0000
Message-ID: <47447.patch.6b4a9e02d019@nixpkgs.nixlore.dev>
In-Reply-To: <47447@nixpkgs.nixlore.dev>
References: <47447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47447/commits/6b4a9e02d0197a61be1012d6fc3400ed17887a10
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/default.nix    |  1 +
 pkgs/games/steam/steam-udev.nix | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/games/steam/steam-udev.nix

diff --git a/pkgs/games/steam/default.nix b/pkgs/games/steam/default.nix
index 5aab54b83221..a307ba6cde92 100644
--- a/pkgs/games/steam/default.nix
+++ b/pkgs/games/steam/default.nix
@@ -11,6 +11,7 @@ let
     steam-runtime = callPackage ./runtime.nix { };
     steam-runtime-wrapped = callPackage ./runtime-wrapped.nix { };
     steam = callPackage ./steam.nix { };
+    steam-udev = callPackage ./steam-udev.nix { };
     steam-fonts = callPackage ./fonts.nix { };
     steam-chrootenv = callPackage ./chrootenv.nix {
       glxinfo-i686 = pkgs.pkgsi686Linux.glxinfo;
diff --git a/pkgs/games/steam/steam-udev.nix b/pkgs/games/steam/steam-udev.nix
new file mode 100644
index 000000000000..c7cabd7a7dab
--- /dev/null
+++ b/pkgs/games/steam/steam-udev.nix
@@ -0,0 +1,22 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name= "steam-udev-${version}";
+  version = "1.0.0.56";
+
+  src = fetchurl {
+    url = "http://repo.steampowered.com/steam/pool/steam/s/steam/steam_${version}.tar.gz"; 
+    sha256 = "01jgp909biqf4rr56kb08jkl7g5xql6r2g4ch6lc71njgcsbn5fs";
+  };
+ 
+  installPhase = ''
+    install -d $out/lib/udev/rules.d
+    install -m644 lib/udev/rules.d/*.rules $out/lib/udev/rules.d
+  '';
+
+  meta = with stdenv.lib; {
+    description = "udev rules for Steam hardware: Steam Controller and HTC Vive";
+    maintainers = with maintainers; [ nyanloutre ];
+    license = licenses.unfreeRedistributable;
+  };
+}
