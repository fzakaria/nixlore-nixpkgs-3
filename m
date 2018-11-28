From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaru: init at 18.10.7
Date: Wed, 28 Nov 2018 00:51:00 +0000
Message-ID: <51153.patch.8dcffb4f2976@nixpkgs.nixlore.dev>
In-Reply-To: <51153@nixpkgs.nixlore.dev>
References: <51153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51153/commits/8dcffb4f2976435aba5609ff8bf63d6717b795d3
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/yaru/default.nix | 32 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/misc/themes/yaru/default.nix

diff --git a/pkgs/misc/themes/yaru/default.nix b/pkgs/misc/themes/yaru/default.nix
new file mode 100644
index 000000000000..9007d3b27c41
--- /dev/null
+++ b/pkgs/misc/themes/yaru/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, meson, ninja, sassc, gtk3, python3 }:
+
+stdenv.mkDerivation rec {
+  name = "yaru-theme-${version}";
+  version = "18.10.7";
+
+  src = fetchFromGitHub {
+    owner = "ubuntu";
+    repo = "yaru";
+    rev = version;
+    sha256 = "1aryri3jk16yrgrhr6c16lfci16cknra28h4k02kfxb51xx7ih60";
+  };
+
+  nativeBuildInputs = [ meson ninja sassc python3 ];
+  buildInputs = [ gtk3 ];
+
+  postPatch = ''
+    for x in icons/meson/post_install.py sessions/meson/{compile-schemas,install-dock-override}; do
+      chmod +x $x
+      patchShebangs $x
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Ubuntu community theme";
+    homepage = https://github.com/ubuntu/yaru;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.dtzWill ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3c4bfaf23e6..a315c9d25978 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22822,6 +22822,8 @@ with pkgs;
 
   yara = callPackage ../tools/security/yara { };
 
+  yaru-theme = callPackage ../misc/themes/yaru { };
+
   yaxg = callPackage ../tools/graphics/yaxg {};
 
   zap = callPackage ../tools/networking/zap { };
