From: "svantepolk" <svantepolk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] raylib: Init at 2.6.0
Date: Tue, 31 Mar 2020 09:18:41 +0000
Message-ID: <83861.patch.ec7bc3258648@nixpkgs.nixlore.dev>
In-Reply-To: <83861@nixpkgs.nixlore.dev>
References: <83861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83861/commits/ec7bc3258648988afc00ab6ec4a3a6dcc4383ce4
X-GitHub-Login: svantepolk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libraylib/default.nix           | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/development/libraries/libraylib/default.nix

diff --git a/pkgs/development/libraries/libraylib/default.nix b/pkgs/development/libraries/libraylib/default.nix
new file mode 100644
index 000000000000..fae77abba68d
--- /dev/null
+++ b/pkgs/development/libraries/libraylib/default.nix
@@ -0,0 +1,36 @@
+with import <nixpkgs> { };
+let
+  version = "2.6.0";
+  name = "raylib-${version}";
+  hash = "494e95eaf8daf3f086116dfd6a5fd2e9a2166fc744eabf4f3067bf887d4fb5ef";
+in
+stdenv.mkDerivation {
+  inherit name;
+
+  meta = {
+    description = "A simple and easy-to-use library to enjoy videogames programming";
+    repo = "raylib";
+    owner = "raysan5";
+    license = stdenv.lib.licenses.zlib;
+    maintainers = [ stdenv.lib.mantainers.svantepolk ];
+    rev = version;
+    sha256 = hash;
+  };
+
+  src = fetchurl {
+    url = "https://github.com/raysan5/raylib/archive/2.6.0.tar.gz";
+    sha256 = hash;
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
+}
