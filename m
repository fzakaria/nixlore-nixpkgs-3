From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: patch missing udev option
Date: Sun, 28 Oct 2018 21:29:13 +0000
Message-ID: <49367.patch.024c4671637b@nixpkgs.nixlore.dev>
In-Reply-To: <49367@nixpkgs.nixlore.dev>
References: <49367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49367/commits/024c4671637bc5d684a5e6231b78a519517da829
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/ValveSoftware/steam-for-linux/issues/4794
---
 pkgs/games/steam/0001-udev-fix.patch | 13 +++++++++++++
 pkgs/games/steam/steam.nix           |  5 +++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/games/steam/0001-udev-fix.patch

diff --git a/pkgs/games/steam/0001-udev-fix.patch b/pkgs/games/steam/0001-udev-fix.patch
new file mode 100644
index 000000000000..45d4c013df3f
--- /dev/null
+++ b/pkgs/games/steam/0001-udev-fix.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/udev/rules.d/60-steam-input.rules b/lib/udev/rules.d/60-steam-input.rules
+index 99c115b..590cff7 100644
+--- a/lib/udev/rules.d/60-steam-input.rules
++++ b/lib/udev/rules.d/60-steam-input.rules
+@@ -1,7 +1,7 @@
+ # Valve USB devices
+ SUBSYSTEM=="usb", ATTRS{idVendor}=="28de", MODE="0666"
+ # Steam Controller udev write access
+-KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess"
++KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput"
+ 
+ # Valve HID devices over USB hidraw
+ KERNEL=="hidraw*", ATTRS{idVendor}=="28de", MODE="0666"
diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
index dd6e9a070b19..462540765f75 100644
--- a/pkgs/games/steam/steam.nix
+++ b/pkgs/games/steam/steam.nix
@@ -12,6 +12,11 @@ in stdenv.mkDerivation rec {
     sha256 = "01jgp909biqf4rr56kb08jkl7g5xql6r2g4ch6lc71njgcsbn5fs";
   };
 
+  patches = [
+    # Fix https://github.com/ValveSoftware/steam-for-linux/issues/4794
+    ./0001-udev-fix.patch
+  ];
+
   makeFlags = [ "DESTDIR=$(out)" "PREFIX=" ];
 
   postInstall = ''
