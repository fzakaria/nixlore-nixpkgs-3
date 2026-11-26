From: "TheKK" <thumbd03803@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.itk: fix build with swig >= 4.5.0
Date: Thu, 26 Nov 2026 06:05:07 +0000
Message-ID: <593451.patch.772780d5a333@nixpkgs.nixlore.dev>
In-Reply-To: <593451@nixpkgs.nixlore.dev>
References: <593451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593451/commits/772780d5a3339d6953a91b4f0788ab9408064074
X-GitHub-Login: TheKK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/itk/generic.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
index b053eeee5828..6fe3f08edb37 100644
--- a/pkgs/development/libraries/itk/generic.nix
+++ b/pkgs/development/libraries/itk/generic.nix
@@ -106,6 +106,14 @@ stdenv.mkDerivation {
         '#include "itkSingletonMacro.h"' \
         '#include "itkSingletonMacro.h"
         #include <cstdint>'
+  ''
+  # swig v4.5.0 removed these Python 2 API macros, but upstream hasn't updated their code yet
+  # see https://github.com/InsightSoftwareConsortium/ITK/issues/7238
+  + lib.optionalString enablePython ''
+    substituteInPlace Wrapping/Generators/Python/PyBase/pyBase.i \
+      --replace-fail "PyInt_Check" "PyLong_Check" \
+      --replace-fail "PyInt_AsLong" "PyLong_AsLong" \
+      --replace-fail "PyInt_FromLong" "PyLong_FromLong"
   '';
 
   cmakeFlags = [
