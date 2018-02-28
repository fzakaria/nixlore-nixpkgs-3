From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduvpn python client: init at 1.0.2
Date: Wed, 28 Feb 2018 14:29:12 +0000
Message-ID: <36122.patch.eb4f3d106457@nixpkgs.nixlore.dev>
In-Reply-To: <36122@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122/commits/eb4f3d10645793b95372de53569c3a484eb38eea
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-eduvpn-client/default.nix          | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/tools/networking/python-eduvpn-client/default.nix

diff --git a/pkgs/tools/networking/python-eduvpn-client/default.nix b/pkgs/tools/networking/python-eduvpn-client/default.nix
new file mode 100644
index 000000000000..69cbabdad238
--- /dev/null
+++ b/pkgs/tools/networking/python-eduvpn-client/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchFromGitHub, gdk_pixbuf, gobjectIntrospection, gtk3
+, libnotify, networkmanager_openvpn, pythonPackages, wrapGAppsHook }:
+
+pythonPackages.buildPythonApplication rec {
+  pname = "eduvpn-client";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "eduvpn";
+    repo = "python-${pname}";
+    rev = version;
+    sha256 = "1jy8dv6i8rhmz5q59xcmwmf5n4bpfchkm4xjc1yi1x77qy8gi7bv";
+  };
+
+  prePatch = ''
+    substituteInPlace eduvpn/util.py \
+      --replace "/usr/local" "$out"
+  '';
+
+  checkInputs = with pythonPackages; [ pytest mock pytestrunner ];
+  nativeBuildInputs = with pythonPackages; [ wrapGAppsHook ];
+
+  propagatedBuildInputs = with pythonPackages; [
+    # Non-Python Dependencies
+    gdk_pixbuf gobjectIntrospection gtk3 libnotify networkmanager_openvpn
+    # Python Dependencies
+    configparser dateutil dbus-python future pygobject3 pynacl requests
+    requests_oauthlib six repoze_lru pillow qrcode pytestrunner
+    ];
+
+  # Checks need X environment
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://eduvpn.org;
+    description = "Linux client and Python client API for eduVPN";
+    longDescription = ''
+      This is the GNU/Linux desktop client and Python API for eduVPN.
+      The Desktop client only works on Linux, but most parts of the
+      API are usable on other platforms also. For the API Python 2.7,
+      3.4+ and pypy are supported.
+    '';
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ leenaars ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 941b3c6310c7..aa6101db60af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1226,6 +1226,8 @@ with pkgs;
 
   edac-utils = callPackage ../os-specific/linux/edac-utils { };
 
+  eduvpn-client = python3Packages.eduvpn-client;
+
   eggdrop = callPackage ../tools/networking/eggdrop { };
 
   elementary-icon-theme = callPackage ../data/icons/elementary-icon-theme { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30bdeebc755b..16476b2af7ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16945,6 +16945,8 @@ EOF
 
   ed25519 = callPackage ../development/python-modules/ed25519 { };
 
+  eduvpn-client = callPackage ../tools/networking/python-eduvpn-client { };
+
   trezor = callPackage ../development/python-modules/trezor { };
 
   trezor_agent = buildPythonPackage rec{
