From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.extractcode-libarchive: fix build
Date: Mon, 28 Dec 2026 17:32:42 +0000
Message-ID: <608591.patch.570ad64ae1f8@nixpkgs.nixlore.dev>
In-Reply-To: <608591@nixpkgs.nixlore.dev>
References: <608591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608591/commits/570ad64ae1f8590a24b01f7de30b782afdaa90aa
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228173242.NJHVwiixUEt-PWbg0I54rP9QKuqDCGIcFr-lQdHD0KE@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/extractcode/libarchive.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/extractcode/libarchive.nix b/pkgs/development/python-modules/extractcode/libarchive.nix
index 2f7d5a7254d4..974ed6007e0c 100644
--- a/pkgs/development/python-modules/extractcode/libarchive.nix
+++ b/pkgs/development/python-modules/extractcode/libarchive.nix
@@ -27,6 +27,11 @@ buildPythonPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/builtins/extractcode_libarchive-linux";
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='3.5.1.210531'" "version='${finalAttrs.version}'"
+  '';
+
   preBuild = ''
     pushd src/extractcode_libarchive/lib
 
