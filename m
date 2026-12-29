From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyelftools: 0.32 -> 0.33
Date: Tue, 29 Dec 2026 07:27:01 +0000
Message-ID: <608833.patch.719cbc5d04a6@nixpkgs.nixlore.dev>
In-Reply-To: <608833@nixpkgs.nixlore.dev>
References: <608833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608833/commits/719cbc5d04a6f99351641e81aebb541a85ed8b18
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../development/python-modules/pyelftools/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
index e37e87140255..d0641eb05258 100644
--- a/pkgs/development/python-modules/pyelftools/default.nix
+++ b/pkgs/development/python-modules/pyelftools/default.nix
@@ -7,16 +7,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyelftools";
-  version = "0.32";
+  version = "0.33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eliben";
     repo = "pyelftools";
-    tag = "v${version}";
-    hash = "sha256-58Twjf7ECOPynQ5KPCTDQWdD3nb7ADJZISozWGRGoXM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NqF5A6PRl4uncwNS9j44fIV7ovlljiucvV2Msv0LK/w=";
   };
 
   build-system = [ setuptools ];
@@ -35,7 +35,6 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for analyzing ELF files and DWARF debugging information";
     homepage = "https://github.com/eliben/pyelftools";
-    changelog = "https://github.com/eliben/pyelftools/blob/v${version}/CHANGES";
     license = with lib.licenses; [
       # Public domain with Unlicense waiver.
       unlicense
@@ -49,4 +48,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "readelf.py";
   };
-}
+})
