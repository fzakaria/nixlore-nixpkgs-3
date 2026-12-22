From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.osxphotos: parallelize tests
Date: Tue, 22 Dec 2026 09:02:32 +0000
Message-ID: <605926.patch.1d60bd4b570d@nixpkgs.nixlore.dev>
In-Reply-To: <605926@nixpkgs.nixlore.dev>
References: <605926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605926/commits/1d60bd4b570d8c8e963c6827acc39bc09cd12122
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d05c4f2930d732af27d0ee0a5147224e51cc9cd0)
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
 
