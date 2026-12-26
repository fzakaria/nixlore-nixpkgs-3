From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] odl-renderer: disable failing test due to qrcode version
Date: Sat, 26 Dec 2026 15:27:46 +0000
Message-ID: <607676.patch.e11954fa9fea@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676/commits/e11954fa9fea0a7e061d3f06884d725f38ab8da9
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226152746.UDOzZX-A43r-woSg8JljnKEUJPnfbSoFn_GpTkcREzA@z>

---
 pkgs/development/python-modules/odl-renderer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/odl-renderer/default.nix b/pkgs/development/python-modules/odl-renderer/default.nix
index 982a3a002920..7925053a1f12 100644
--- a/pkgs/development/python-modules/odl-renderer/default.nix
+++ b/pkgs/development/python-modules/odl-renderer/default.nix
@@ -78,6 +78,8 @@ buildPythonPackage (finalAttrs: {
     "tests/visual/test_text_rendering.py::TestTextVisualRegression::test_text_size"
     "tests/visual/test_text_rendering.py::TestTextVisualRegression::test_text_sizes"
     "tests/visual/test_transform_rendering.py::TestTransformVisualRegression::test_rotated_text"
+    # PNG image output mismatch due to mismatching qrcode version
+    "tests/visual/test_qrcode_rendering.py::TestQRCodeVisualRegression::test_qrcode_text"
   ];
 
   pythonImportsCheck = [
