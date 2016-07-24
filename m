From: "Andrew Miloradovsky" <miloradovsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmagnify: init at 0.1.0 (#17222)
Date: Sun, 24 Jul 2016 00:45:53 +0000
Message-ID: <17222.patch.180639ad43dc@nixpkgs.nixlore.dev>
In-Reply-To: <17222@nixpkgs.nixlore.dev>
References: <17222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17222/commits/180639ad43dc31c35bd84550a516f24fc45e2c77
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tiny screen magnifier for X11
---
 pkgs/tools/X11/xmagnify/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  4 +++-
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/X11/xmagnify/default.nix

diff --git a/pkgs/tools/X11/xmagnify/default.nix b/pkgs/tools/X11/xmagnify/default.nix
new file mode 100644
index 000000000000..ecc1f6b6f25c
--- /dev/null
+++ b/pkgs/tools/X11/xmagnify/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitLab, libX11, xproto }:
+
+stdenv.mkDerivation rec {
+  name = "xmagnify-0.1.0";
+
+  src = fetchFromGitLab {
+    owner = "amiloradovsky";
+    repo = "magnify";
+    rev = "0.1.0";  # 56da280173e9d0bd7b3769e07ba485cb4db35869
+    sha256 = "1ngnp5f5zl3v35vhbdyjpymy6mwrs0476fm5nd7dzkba7n841jdh";
+  };
+
+  prePatch = ''substituteInPlace ./Makefile --replace /usr $out'';
+
+  buildInputs = [ libX11 xproto ];
+
+  meta = with stdenv.lib; {
+    description = "Tiny screen magnifier for X11";
+    homepage = https://gitlab.com/amiloradovsky/magnify;
+    license = licenses.mit;  # or GPL2+, optionally
+    maintainers = with maintainers; [ amiloradovsky ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecd195472c9c..1acd03dad3e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17429,7 +17429,9 @@ in
 
   xhyve = callPackage ../applications/virtualization/xhyve { };
 
-  xinput_calibrator = callPackage ../tools/X11/xinput_calibrator {};
+  xinput_calibrator = callPackage ../tools/X11/xinput_calibrator { };
+
+  xmagnify = callPackage ../tools/X11/xmagnify { };
 
   xosd = callPackage ../misc/xosd { };
 
