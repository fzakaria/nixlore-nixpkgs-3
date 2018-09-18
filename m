From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-x11-client: init at 0.0.4.1
Date: Tue, 18 Sep 2018 13:29:42 +0000
Message-ID: <46833.patch.fa4a02b88088@nixpkgs.nixlore.dev>
In-Reply-To: <46833@nixpkgs.nixlore.dev>
References: <46833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46833/commits/fa4a02b88088229452efc5c237408af184c092dc
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/default.nix              |  1 +
 .../desktops/deepin/go-x11-client/default.nix | 24 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/desktops/deepin/go-x11-client/default.nix

diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index f85d51b2072d..731f15e9b3f0 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -25,6 +25,7 @@ let
     go-dbus-generator = callPackage ./go-dbus-generator { };
     go-gir-generator = callPackage ./go-gir-generator { };
     go-lib = callPackage ./go-lib { };
+    go-x11-client = callPackage ./go-x11-client { };
     qt5dxcb-plugin = callPackage ./qt5dxcb-plugin { };
     qt5integration = callPackage ./qt5integration { };
 
diff --git a/pkgs/desktops/deepin/go-x11-client/default.nix b/pkgs/desktops/deepin/go-x11-client/default.nix
new file mode 100644
index 000000000000..264d24c13d66
--- /dev/null
+++ b/pkgs/desktops/deepin/go-x11-client/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "go-x11-client";
+  version = "0.0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "11n2m3ipyxb5v0bh098lrc24jjdmfavjbas8r8n3jkzb9953883q";
+  };
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with stdenv.lib; {
+    description = "A X11 client Go bindings for Deepin Desktop Environment";
+    homepage = https://github.com/linuxdeepin/go-x11-client;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
