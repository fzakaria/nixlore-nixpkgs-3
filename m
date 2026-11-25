From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vtk: fix vtkOpenFOAMReader.h with libc++ 22
Date: Wed, 25 Nov 2026 14:35:19 +0000
Message-ID: <593101.patch.6ee683e65736@nixpkgs.nixlore.dev>
In-Reply-To: <593101@nixpkgs.nixlore.dev>
References: <593101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593101/commits/6ee683e65736194fd0bb533c2a0f7fa4a95d5983
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/vtk/generic.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 8e8cf4acbb2a..02dadf3df9df 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -142,6 +142,16 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         "target_compile_features(pegtl" \
         "target_compile_features(vtkpegtl"
+  ''
+  # The installed header uses std::vector<vtkSmartPointer<...>> with only a
+  # forward declaration of vtkSmartPointer, which libc++ 22 rejects in
+  # consumers such as paraview
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace IO/Geometry/vtkOpenFOAMReader.h \
+      --replace-fail \
+        "#include <mutex> // For std::mutex" \
+        "#include <mutex> // For std::mutex
+    #include \"vtkSmartPointer.h\" // For std::vector<vtkSmartPointer<...>>"
   '';
 
   src = fetchurl {
