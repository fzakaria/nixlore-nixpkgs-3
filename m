From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] plasma-hud:init at 19.10.1
Date: Sun, 24 Nov 2019 23:01:51 +0000
Message-ID: <74085.patch.d14e05dca275@nixpkgs.nixlore.dev>
In-Reply-To: <74085@nixpkgs.nixlore.dev>
References: <74085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74085/commits/d14e05dca2751915fe0bf4174682229afd5b8db5
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/plasma-hud/default.nix | 32 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  3 +++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/misc/plasma-hud/default.nix

diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
new file mode 100644
index 000000000000..281a28d9e892
--- /dev/null
+++ b/pkgs/misc/plasma-hud/default.nix
@@ -0,0 +1,32 @@
+{python3, fetchFromGitHub, rofi, gobject-introspection}:
+with python3.pkgs;
+buildPythonApplication rec{
+  pname = "plasma-hud";
+  version = "19.10.1";
+
+  src = fetchFromGitHub {
+    owner = "Zren";
+    repo = pname;
+    rev = version;
+    sha256 = "19vlc156jfdamw7q1pc78fmlf0h3sff5ar3di9j316vbb60js16l";
+  };
+
+  propagatedBuildInputs = [
+    rofi
+    dbus-python
+    setproctitle
+    xlib
+    pygobject3
+    gobject-introspection
+  ];
+  format = "other";
+  patchPhase = ''
+    sed -i "s:/usr/lib/plasma-hud:$out/bin:" etc/xdg/autostart/plasma-hud.desktop
+  '';
+  installPhase = ''
+    patchShebangs
+    mkdir -p $out/{bin,etc/xdg/autostart}
+    cp -r {$src/usr/lib/plasma-hud,$out/bin}/plasma-hud
+    cp -r {$src,$out}/etc
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5937fc95a78d..6e66e9623ed2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13537,6 +13537,9 @@ in
 
   pyotherside = libsForQt5.callPackage ../development/libraries/pyotherside {};
 
+  plasma-hud = callPackage ../misc/plasma-hud/default.nix { };
+
+
   re2 = callPackage ../development/libraries/re2 { };
 
   qbs = libsForQt5.callPackage ../development/tools/build-managers/qbs { };
