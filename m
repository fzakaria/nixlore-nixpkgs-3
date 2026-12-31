From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] paraview: 6.0.1 -> 6.2.1
Date: Thu, 31 Dec 2026 01:46:32 +0000
Message-ID: <609675.patch.7178773dfc9e@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/7178773dfc9efe80a2df602fee6bac7e9eb16af2
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014632.8zNSN1xDyeAdCa4TANlGhYclnl756mskSBEPnR8jLEU@z>

ParaView 6.0.1 targets VTK 9.5 and requires VTK::doubleconversion, which
was removed in VTK 9.7. ParaView 6.2 is based on VTK 9.7.

Drop the Qt 6.10.1 and C++20 fmt workarounds, which are fixed upstream.
---
 pkgs/by-name/pa/paraview/package.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index 936a8dfe770d..a581350eac32 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -12,23 +12,23 @@
 let
   paraviewFilesUrl = "https://www.paraview.org/files";
   doc = fetchurl {
-    url = "${paraviewFilesUrl}/v6.0/ParaViewGettingStarted-6.0.1.pdf";
+    url = "${paraviewFilesUrl}/v6.2/ParaViewGettingStarted-6.2.1.pdf";
     name = "GettingStarted.pdf";
-    hash = "sha256-2ghvb0UXa0Z/YGWzCchB1NKowRdlC/ZQCI3y0tZUdbo=";
+    hash = "sha256-kCMad6kM2lpISGc5pxiXUlbv8voIe4QVrFwo+mMVooI=";
   };
   examples = fetchurl {
-    # see https://gitlab.kitware.com/paraview/paraview-superbuild/-/blob/v6.0.0/versions.cmake?ref_type=tags#L21
+    # see https://gitlab.kitware.com/paraview/paraview-superbuild/-/blob/v6.2.1/versions.cmake?ref_type=tags#L29
     url = "${paraviewFilesUrl}/data/ParaViewTutorialData-20220629.tar.gz";
     hash = "sha256-OCLvWlwhBL9R981zXWZueMyXVeiqbxsmUYcwIu1doQ4=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "paraview";
-  version = "6.0.1";
+  version = "6.2.1";
 
   src = fetchurl {
     url = "${paraviewFilesUrl}/v${lib.versions.majorMinor finalAttrs.version}/ParaView-v${finalAttrs.version}.tar.xz";
-    hash = "sha256-XlasevXpJbPP0/q4JHCTPLq8fo/ah+FK9k+ZXWBk6wY=";
+    hash = "sha256-VLWaiNXmh5RUBdvPMeJwmoRw5jprbfxwXxpHymCNQ8Q=";
   };
 
   postPatch = ''
@@ -37,17 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     # See https://gitlab.kitware.com/paraview/paraview/-/issues/23043.
     substituteInPlace Remoting/Core/vtkPVFileInformation.cxx \
       --replace-fail "return resource_dir;" "return \"$out/share/paraview\";"
-
-    # fix build against qt-6.10.1
-    substituteInPlace Qt/Core/{pqFlatTreeViewEventTranslator,pqQVTKWidgetEventTranslator}.cxx \
-      ThirdParty/QtTesting/vtkqttesting/{pqAbstractItemViewEventTranslator,pqBasicWidgetEventTranslator}.cxx \
-      --replace-fail "mouseEvent->buttons()" "static_cast<int>(mouseEvent->buttons())" \
-      --replace-fail "mouseEvent->modifiers()" "static_cast<int>(mouseEvent->modifiers())"
-
-    # fix build with C++20, adapted from upstream commit 930e016d
-    # https://gitlab.kitware.com/paraview/paraview/-/commit/930e016d
-    substituteInPlace VTKExtensions/Core/vtkPVStringFormatter.cxx \
-      --replace-fail "fmt::format(formattableString)" "fmt::format(fmt::runtime(formattableString))"
   '';
 
   nativeBuildInputs = [
