From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] ants: fix build with VTK 9.7
Date: Thu, 31 Dec 2026 01:46:43 +0000
Message-ID: <609675.patch.5cd76580b34b@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/5cd76580b34b2b1900b6f4fa1cb3d4dd9d6db8ef
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014643.K8TUamOZzLKv4fir-Antt_8YPT1iXk47uKZU3L6GpC4@z>

VTK 9.7 removed vtkRenderer::AddActor2D. Use its equivalent AddViewProp.
---
 pkgs/by-name/an/ants/package.nix   |  3 +++
 pkgs/by-name/an/ants/vtk-9.7.patch | 22 ++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/an/ants/vtk-9.7.patch

diff --git a/pkgs/by-name/an/ants/package.nix b/pkgs/by-name/an/ants/package.nix
index 5f131c67ec2b..938cf61efb4b 100644
--- a/pkgs/by-name/an/ants/package.nix
+++ b/pkgs/by-name/an/ants/package.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6ncoXhIlEjZL7ABdqpupM7ebWKYeUits37SbT0Jr1Lk=";
   };
 
+  # Replace vtkRenderer::AddActor2D, removed in VTK 9.7; to be removed once ANTs supports it
+  patches = [ ./vtk-9.7.patch ];
+
   nativeBuildInputs = [
     cmake
     makeBinaryWrapper
diff --git a/pkgs/by-name/an/ants/vtk-9.7.patch b/pkgs/by-name/an/ants/vtk-9.7.patch
new file mode 100644
index 000000000000..9ae9a9516650
--- /dev/null
+++ b/pkgs/by-name/an/ants/vtk-9.7.patch
@@ -0,0 +1,22 @@
+--- a/Examples/antsSurf.cxx
++++ b/Examples/antsSurf.cxx
+@@ -161,7 +161,7 @@
+ 
+     scalarBar->VisibilityOn();
+ 
+-    renderer->AddActor2D(scalarBar);
++    renderer->AddViewProp(scalarBar);
+   }
+ 
+   renderWindow->Render();
+--- a/Examples/GetMeshAndTopology.cxx
++++ b/Examples/GetMeshAndTopology.cxx
+@@ -189,7 +189,7 @@
+   actor->GetProperty()->ShadingOff();
+   ren1->AddActor(actor);
+   ren1->SetBackground(1, 1, 1); // Background color
+-  ren1->AddActor2D(scalarBar);
++  ren1->AddViewProp(scalarBar);
+   renWin->Render();
+ 
+   if (offscreen.length() > 4)
