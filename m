From: "Andrew Cobb" <andrew.cobb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kupfer: init at 319
Date: Tue, 29 Aug 2017 22:58:45 +0000
Message-ID: <28719.patch.3a3ea0921ba8@nixpkgs.nixlore.dev>
In-Reply-To: <28719@nixpkgs.nixlore.dev>
References: <28719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28719/commits/3a3ea0921ba85e6e861d775563be660a80c0367b
X-GitHub-Login: cobbal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kupfer/default.nix | 52 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/applications/misc/kupfer/default.nix

diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
new file mode 100644
index 000000000000..3f0affe41094
--- /dev/null
+++ b/pkgs/applications/misc/kupfer/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, makeWrapper
+, fetchurl
+, intltool
+, python3Packages
+, gtk3
+, dbus
+, libwnck3
+, keybinder3
+, hicolor_icon_theme
+}:
+
+let inherit (python3Packages) mkPythonDerivation pygobject3 pyxdg dbus-python docutils;
+in  mkPythonDerivation rec {
+  name = "kupfer-${version}";
+  version = "319";
+  # Since this is an application, don't prefix it with python3.x-
+  namePrefix = "";
+
+  src = fetchurl {
+    url = "https://github.com/kupferlauncher/kupfer/releases/download/v${version}/kupfer-v${version}.tar.xz";
+    sha256 = "0c9xjx13r8ckfr4az116bhxsd3pk78v04c3lz6lqhraak0rp4d92";
+  };
+
+  buildInputs = [ intltool hicolor_icon_theme docutils ];
+  propagatedBuildInputs = [ pygobject3 gtk3 pyxdg dbus dbus-python libwnck3 keybinder3 ];
+
+  configurePhase = ''
+    ./waf configure --prefix=$prefix
+  '';
+
+  buildPhase = ''
+    ./waf
+  '';
+
+  installPhase = ''
+    ./waf install
+
+    # TODO: we're capturing unneeded build inputs here...
+    wrapProgram $out/bin/kupfer \
+        --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
+        --prefix PYTHONPATH : "$PYTHONPATH" \
+        --set PYTHONNOUSERSITE 1
+  '';
+
+  meta = with lib; {
+    description = "A smart, quick launcher";
+    homepage    = "https://kupferlauncher.github.io/";
+    license     = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94b1c68804c9..6fa64ec13218 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14976,6 +14976,8 @@ with pkgs;
     go = go_1_7;
   };
 
+  kupfer = callPackage ../applications/misc/kupfer { };
+
   lame = callPackage ../development/libraries/lame { };
 
   larswm = callPackage ../applications/window-managers/larswm { };
