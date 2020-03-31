From: "svantepolk" <svantepolk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! fixup! raylib: Init at 2.6.0
Date: Tue, 31 Mar 2020 09:18:43 +0000
Message-ID: <83861.patch.6628a58e271d@nixpkgs.nixlore.dev>
In-Reply-To: <83861@nixpkgs.nixlore.dev>
References: <83861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83861/commits/6628a58e271d6c01f0f2ee0f731b77e148cc562b
X-GitHub-Login: svantepolk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libraylib/default.nix           | 30 -------------------
 pkgs/development/libraries/raylib/default.nix | 30 +++++++++++++++++++
 2 files changed, 30 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/libraries/libraylib/default.nix
 create mode 100644 pkgs/development/libraries/raylib/default.nix

diff --git a/pkgs/development/libraries/libraylib/default.nix b/pkgs/development/libraries/libraylib/default.nix
deleted file mode 100644
index f9bdf93c0fed..000000000000
--- a/pkgs/development/libraries/libraylib/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-with import <nixpkgs> { };
-
-stdenv.mkDerivation {
-  pname = "raylib";
-  version = "2.6.0";
-
-  src = fetchurl {
-    url = "https://github.com/raysan5/raylib/archive/2.6.0.tar.gz";
-    sha256 = "494e95eaf8daf3f086116dfd6a5fd2e9a2166fc744eabf4f3067bf887d4fb5ef";
-  };
-
-  buildInputs = [
-    libGL
-    xorg.libX11
-    xorg.libXcursor
-    xorg.libXrandr
-    xorg.libXinerama
-    xlibs.libXi
-    xlibs.libXext
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = {
-    description = "A simple and easy-to-use library to enjoy videogames programming";
-    homepage = "https://www.raylib.com";
-    license = stdenv.lib.licenses.zlib;
-    maintainers = [ stdenv.lib.mantainers.svantepolk ];
-  };
-}
diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
new file mode 100644
index 000000000000..f9bdf93c0fed
--- /dev/null
+++ b/pkgs/development/libraries/raylib/default.nix
@@ -0,0 +1,30 @@
+with import <nixpkgs> { };
+
+stdenv.mkDerivation {
+  pname = "raylib";
+  version = "2.6.0";
+
+  src = fetchurl {
+    url = "https://github.com/raysan5/raylib/archive/2.6.0.tar.gz";
+    sha256 = "494e95eaf8daf3f086116dfd6a5fd2e9a2166fc744eabf4f3067bf887d4fb5ef";
+  };
+
+  buildInputs = [
+    libGL
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXrandr
+    xorg.libXinerama
+    xlibs.libXi
+    xlibs.libXext
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "A simple and easy-to-use library to enjoy videogames programming";
+    homepage = "https://www.raylib.com";
+    license = stdenv.lib.licenses.zlib;
+    maintainers = [ stdenv.lib.mantainers.svantepolk ];
+  };
+}
