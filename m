From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qupzilla: init at 2.1.2
Date: Sun, 17 Sep 2017 03:01:33 +0000
Message-ID: <29488.patch.0caa68482371@nixpkgs.nixlore.dev>
In-Reply-To: <29488@nixpkgs.nixlore.dev>
References: <29488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29488/commits/0caa68482371199c868aea1cb327210ecd999f3f
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/qupzilla/default.nix  | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/qupzilla/default.nix

diff --git a/pkgs/applications/networking/browsers/qupzilla/default.nix b/pkgs/applications/networking/browsers/qupzilla/default.nix
new file mode 100644
index 000000000000..d62095905d1d
--- /dev/null
+++ b/pkgs/applications/networking/browsers/qupzilla/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, qt5 }:
+
+stdenv.mkDerivation rec {
+  name = "qupzilla";
+  version = "2.1.2";
+
+
+  src = fetchFromGitHub {
+    owner = "QupZilla";
+    repo = "qupzilla";
+    rev = "v${version}";
+    sha256 = "06s50hynnmb3k42a0a5jg6ql58wv19cskvnzmcmi46wcm676shgy";
+  };
+
+  patchPhase = ''
+    sed -i 's,d_prefix = .*,d_prefix = '$out',' src/defines.pri
+  '';
+
+  nativeBuildInputs = with qt5; [ qmake ];
+  buildInputs = with qt5; [ full qtwebengine qtx11extras ];
+
+  meta = with stdenv.lib; {
+    inherit (qt5.qtbase.meta) platforms;
+    homepage = https://github.com/QupZilla/qupzilla;
+    description = "Cross-platform Qt web browser";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ disassembler ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19cf31f4e80e..ff6ca0c13708 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15963,6 +15963,8 @@ with pkgs;
     gst-plugins-bad = null;
   };
 
+  qupzilla = libsForQt5.callPackage ../applications/networking/browsers/qupzilla {};
+
   qutebrowser = libsForQt5.callPackage ../applications/networking/browsers/qutebrowser {
     inherit (python3Packages) buildPythonApplication pyqt5 jinja2 pygments pyyaml pypeg2 cssutils pyopengl;
     inherit (gst_all_1) gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-libav;
