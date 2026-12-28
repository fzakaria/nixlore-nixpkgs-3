From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.typecode-libmagic: fix metadata version mismatch
Date: Mon, 28 Dec 2026 17:32:43 +0000
Message-ID: <608591.patch.51ae8b6db2f6@nixpkgs.nixlore.dev>
In-Reply-To: <608591@nixpkgs.nixlore.dev>
References: <608591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608591/commits/51ae8b6db2f6fa135a928aa10a4dfb310185379a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228173243.neUjcsc0yHXgmtxJbGdhUaCjnlxdTggqHjSpEgdiZsw@z>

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
