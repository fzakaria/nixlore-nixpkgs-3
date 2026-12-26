From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.python-escpos: skip failing test
Date: Sat, 26 Dec 2026 15:27:46 +0000
Message-ID: <607676.patch.455d49d97f9e@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676/commits/455d49d97f9e0f138d03b0ea5a8c42a9c7b6b361
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-escpos/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/python-escpos/default.nix b/pkgs/development/python-modules/python-escpos/default.nix
index a22e446e8f95..12b20a0e1b88 100644
--- a/pkgs/development/python-modules/python-escpos/default.nix
+++ b/pkgs/development/python-modules/python-escpos/default.nix
@@ -87,6 +87,10 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.all;
 
+  disabledTests = [
+    "test_image" # fails on exact byte comparison due to qrcode library version mismatch
+  ];
+
   pythonImportsCheck = [ "escpos" ];
 
   meta = {
