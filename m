From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.extractcode-7z: fix build
Date: Mon, 28 Dec 2026 17:32:40 +0000
Message-ID: <608591.patch.c0b216ee67af@nixpkgs.nixlore.dev>
In-Reply-To: <608591@nixpkgs.nixlore.dev>
References: <608591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608591/commits/c0b216ee67af2055677b0e8fcbdfa4a0e15ea927
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/extractcode/7z.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
index c19b818753b0..ff84b0fe48eb 100644
--- a/pkgs/development/python-modules/extractcode/7z.nix
+++ b/pkgs/development/python-modules/extractcode/7z.nix
@@ -20,6 +20,11 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/builtins/extractcode_7z-linux";
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='5.39.210531'" "version='${finalAttrs.version}'"
+  '';
+
   propagatedBuildInputs = [ plugincode ];
 
   preBuild = ''
