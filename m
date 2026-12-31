From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] rPackages.rvtk: point VTK_LIBS at the vtk lib output
Date: Thu, 31 Dec 2026 01:46:41 +0000
Message-ID: <609675.patch.53e7d92f0d7a@nixpkgs.nixlore.dev>
In-Reply-To: <609675@nixpkgs.nixlore.dev>
References: <609675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609675/commits/53e7d92f0d7a50861fe3c923df19242561c4d2e2
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231014641.DhYh_jCj4IywDSfOBpkHPzuoUyJnub6nBdcum1haXtI@z>

VTK_DIR has to be the dev output so that configure finds the headers, but
configure also derives -L and -rpath from it. Dependents such as
rPackages.riot then fail to link.
---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index edb31d210284..ccb4563d933f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3322,6 +3322,12 @@ let
       env = (attrs.env or { }) // {
         VTK_DIR = "${lib.getDev pkgs.vtk}";
       };
+      # configure derives the library path from VTK_DIR, but the libraries
+      # live in a separate output from the headers.
+      postInstall = (attrs.postInstall or "") + ''
+        substituteInPlace "$out/library/rvtk/vtk.conf" \
+          --replace-fail "${lib.getDev pkgs.vtk}/lib" "${lib.getLib pkgs.vtk}/lib"
+      '';
     });
 
     s2 = old.s2.overrideAttrs (attrs: {
