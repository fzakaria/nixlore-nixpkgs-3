From: "Scott Hamilton" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zxing-cpp: init at latest commit from march-20-2019
Date: Mon, 18 May 2020 12:47:18 +0000
Message-ID: <88065.patch.dc6fa0cc7eb0@nixpkgs.nixlore.dev>
In-Reply-To: <88065@nixpkgs.nixlore.dev>
References: <88065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88065/commits/dc6fa0cc7eb088bcc6355c014204ebe4aa5cb97f
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/zxing-cpp/default.nix | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/tools/graphics/zxing-cpp/default.nix

diff --git a/pkgs/tools/graphics/zxing-cpp/default.nix b/pkgs/tools/graphics/zxing-cpp/default.nix
new file mode 100644
index 000000000000..05c2451f0814
--- /dev/null
+++ b/pkgs/tools/graphics/zxing-cpp/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, opencv
+}:
+stdenv.mkDerivation rec {
+
+  pname = "zxing-cpp";
+  version = "0.0";
+
+  src = fetchFromGitHub {
+    owner = "glassechidna";
+    repo = "zxing-cpp";
+    # No release tag yet, defaulting to latest commit
+    rev = "e0e40ddec63f38405aca5c8c1ff60b85ec8b1f10";
+    sha256 = "03mbqf156047nqmq00qkwk9lvcmi9iknim2b2jv59h9qywjzypxq";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ opencv ];
+
+  meta = {
+    description = "Zebra Crossing barcode scanning library ported to c++";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/glassechidna/zxing-cpp";
+    maintainers = with lib.maintainers; [ shamilton ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
