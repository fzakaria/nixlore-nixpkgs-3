From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paraview: fix build with libc++ 22
Date: Wed, 25 Nov 2026 14:35:20 +0000
Message-ID: <593101.patch.812896cec7b2@nixpkgs.nixlore.dev>
In-Reply-To: <593101@nixpkgs.nixlore.dev>
References: <593101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593101/commits/812896cec7b21417686d6763526c62964b37739a
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/paraview/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index 936a8dfe770d..a93fb98f0c9c 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -48,6 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     # https://gitlab.kitware.com/paraview/paraview/-/commit/930e016d
     substituteInPlace VTKExtensions/Core/vtkPVStringFormatter.cxx \
       --replace-fail "fmt::format(formattableString)" "fmt::format(fmt::runtime(formattableString))"
+
+    # std::vector<vtkStdString> needs the complete type with libc++ 22
+    substituteInPlace Utilities/VisItBridge/databases/readers/OpenFOAM/visit_vtkOpenFOAMReader.h \
+      --replace-fail "class vtkStdString;" "#include <vtkStdString.h>"
   '';
 
   nativeBuildInputs = [
