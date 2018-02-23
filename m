From: "john johnstone" <jjohnstone@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add autokey application
Date: Fri, 23 Feb 2018 11:47:49 +0000
Message-ID: <35392.patch.faf0faab9dc6@nixpkgs.nixlore.dev>
In-Reply-To: <35392@nixpkgs.nixlore.dev>
References: <35392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35392/commits/faf0faab9dc6c8de8eada4992ab86a808c2c2196
X-GitHub-Login: JohnJohnstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/autokey/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/X11/autokey/default.nix

diff --git a/pkgs/tools/X11/autokey/default.nix b/pkgs/tools/X11/autokey/default.nix
new file mode 100644
index 000000000000..1bc694235a00
--- /dev/null
+++ b/pkgs/tools/X11/autokey/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "autokey";
+  version  = "0.94.0";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/autokey/autokey/archive/v${version}.tar.gz";
+    sha256 = "619c5b93c015ab79176f98d6a0a17f14706cf23e9b79d5ffc5c0295b2ec88612";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ xlib pyinotify dbus-python ];
+
+  pythonPath = with python3Packages;
+                  [ dbus-python ];
+
+  meta = with stdenv.lib; {
+    description = "Autokey";
+    homepage = https://github.com/autokey/autokey;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15f103b4c514..307ee04a7dcb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -598,6 +598,8 @@ with pkgs;
 
   autorevision = callPackage ../tools/misc/autorevision { };
 
+  autokey = callPackage ../tools/x11/autokey { };
+
   bcachefs-tools = callPackage ../tools/filesystems/bcachefs-tools { };
 
   bmap-tools = callPackage ../tools/misc/bmap-tools { };
