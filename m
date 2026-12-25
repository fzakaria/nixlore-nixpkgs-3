From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hid-parser: relax flit-core bound
Date: Fri, 25 Dec 2026 09:42:18 +0000
Message-ID: <607160.patch.d3af01b570dc@nixpkgs.nixlore.dev>
In-Reply-To: <607160@nixpkgs.nixlore.dev>
References: <607160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607160/commits/d3af01b570dc4bb7a91703e03f4cd1e924d8efea
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hid-parser/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/hid-parser/default.nix b/pkgs/development/python-modules/hid-parser/default.nix
index 4ac5ade3d0bb..9a6029056943 100644
--- a/pkgs/development/python-modules/hid-parser/default.nix
+++ b/pkgs/development/python-modules/hid-parser/default.nix
@@ -19,6 +19,13 @@ buildPythonPackage rec {
     hash = "sha256-8aGyLTsBK5etwbqFkNinbLHCt20fsQEmuBvu3RrwCDA=";
   };
 
+  # Works with flit 4 since it uses the [project] table:
+  # https://github.com/pypa/flit/blob/4.2.0/doc/history.rst?plain=1#L77-L79
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "'flit_core >=3.2,<4'" "'flit_core'"
+  '';
+
   build-system = [ flit-core ];
 
   nativeCheckInputs = [
