From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.typecode-libmagic: fix metadata version mismatch
Date: Mon, 28 Dec 2026 17:32:41 +0000
Message-ID: <608591.patch.1f289659226a@nixpkgs.nixlore.dev>
In-Reply-To: <608591@nixpkgs.nixlore.dev>
References: <608591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608591/commits/1f289659226a6bfdc7bba6c74801097a9cd357ef
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228173241.efqaA-XQFgvLlg_D25xiShc7KzFz3P7HSpon_tFdkWs@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/typecode/libmagic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/typecode/libmagic.nix b/pkgs/development/python-modules/typecode/libmagic.nix
index e7869f01b6f6..a82405f3212a 100644
--- a/pkgs/development/python-modules/typecode/libmagic.nix
+++ b/pkgs/development/python-modules/typecode/libmagic.nix
@@ -20,6 +20,11 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/builtins/typecode_libmagic-linux";
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='5.39.210531'" "version='${finalAttrs.version}'"
+  '';
+
   propagatedBuildInputs = [ plugincode ];
 
   preBuild = ''
