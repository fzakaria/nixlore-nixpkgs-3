From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.osxphotos: parallelize tests
Date: Sat, 19 Dec 2026 00:21:53 +0000
Message-ID: <604459.patch.d05c4f2930d7@nixpkgs.nixlore.dev>
In-Reply-To: <604459@nixpkgs.nixlore.dev>
References: <604459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604459/commits/d05c4f2930d732af27d0ee0a5147224e51cc9cd0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osxphotos/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index ca527f55ca11..81efd74fea8c 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -38,6 +38,7 @@
   python,
   pytestCheckHook,
   pytest-mock,
+  pytest-xdist,
   writableTmpDirAsHomeHook,
 }:
 
@@ -114,6 +115,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
+    pytest-xdist
     writableTmpDirAsHomeHook
   ];
 
