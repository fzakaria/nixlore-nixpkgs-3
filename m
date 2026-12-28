From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.extractcode-7z: fix build
Date: Mon, 28 Dec 2026 17:32:40 +0000
Message-ID: <608591.patch.000842bc7003@nixpkgs.nixlore.dev>
In-Reply-To: <608591@nixpkgs.nixlore.dev>
References: <608591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608591/commits/000842bc70037499d2d342d48f2db7b381598828
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228173240.-Eop72ETmZjFCRmYkK31nrKEFtry_AzbF-vMS2EUFtM@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/extractcode/7z.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
index c19b818753b0..d630bfa99b00 100644
--- a/pkgs/development/python-modules/extractcode/7z.nix
+++ b/pkgs/development/python-modules/extractcode/7z.nix
@@ -20,6 +20,11 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/builtins/extractcode_7z-linux";
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='16.5.210531'" "version='${finalAttrs.version}'"
+  '';
+
   propagatedBuildInputs = [ plugincode ];
 
   preBuild = ''
