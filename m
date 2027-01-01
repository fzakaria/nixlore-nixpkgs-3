From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mir-qualia: migrate to pyproject
Date: Fri, 01 Jan 2027 23:20:39 +0000
Message-ID: <610351.patch.3d312be83850@nixpkgs.nixlore.dev>
In-Reply-To: <610351@nixpkgs.nixlore.dev>
References: <610351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610351/commits/3d312be83850590dc099a0b9d781b946d5e9a15f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mir-qualia/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mir-qualia/package.nix b/pkgs/by-name/mi/mir-qualia/package.nix
index cf1ca8593f11..d7aba519c73f 100644
--- a/pkgs/by-name/mi/mir-qualia/package.nix
+++ b/pkgs/by-name/mi/mir-qualia/package.nix
@@ -7,16 +7,17 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mir.qualia";
   version = "2.0.0";
-  format = "setuptools";
-  doCheck = false; # 2.0.0-released pytests are broken
-
-  buildInputs = with python3Packages; [ pytest ];
+  pyproject = true;
 
   src = fetchurl {
     url = "mirror://pypi/m/mir.qualia/mir.qualia-${finalAttrs.version}.tar.gz";
-    sha256 = "1ybq6jb5clh9hw0sp3idp4hjv2gkm9yiaph48gcc208affflc8m9";
+    hash = "sha256-qSJGnXMKAcHYQwReFX2q84ktIbktjqsBhwlSVpY0ePk=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
+  buildInputs = with python3Packages; [ pytest ];
+
   meta = {
     description = "Dynamically enable sections of config files";
     mainProgram = "qualia";
