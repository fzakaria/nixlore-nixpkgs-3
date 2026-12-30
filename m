From: "thomasgho" <thomasgho@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshlab: use upstream desktop file
Date: Wed, 30 Dec 2026 02:14:10 +0000
Message-ID: <609243.patch.bb3bf7cb1b6a@nixpkgs.nixlore.dev>
In-Reply-To: <609243@nixpkgs.nixlore.dev>
References: <609243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609243/commits/bb3bf7cb1b6a1bab9fae566f2fa24044228e7827
X-GitHub-Login: thomasgho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshlab/meshlab.desktop | 14 --------------
 pkgs/by-name/me/meshlab/package.nix     |  4 ----
 2 files changed, 18 deletions(-)
 delete mode 100644 pkgs/by-name/me/meshlab/meshlab.desktop

diff --git a/pkgs/by-name/me/meshlab/meshlab.desktop b/pkgs/by-name/me/meshlab/meshlab.desktop
deleted file mode 100644
index aa8de186440d..000000000000
--- a/pkgs/by-name/me/meshlab/meshlab.desktop
+++ /dev/null
@@ -1,14 +0,0 @@
-[Desktop Entry]
-Name=MeshLab
-Version=@version@
-Name[en_GB]=MeshLab
-GenericName=Mesh processing
-GenericName[en_GB]=Mesh processing
-Comment=View and process meshes
-Type=Application
-Exec=@out@/bin/meshlab %U
-TryExec=@out@/bin/meshlab
-Icon=@out@/share/icons/hicolor/meshlab.png
-Terminal=false
-MimeType=model/mesh;application/x-3ds;image/x-3ds;model/x-ply;application/sla;model/x-quad-object;model/x-geomview-off;application/x-cyclone-ptx;application/x-vmi;application/x-bre;model/vnd.collada+xml;model/openctm;application/x-expe-binary;application/x-expe-ascii;application/x-xyz;application/x-gts;chemical/x-pdb;application/x-tri;application/x-asc;model/x3d+xml;model/x3d+vrml;model/vrml;model/u3d;model/idtf;
-Categories=Graphics;3DGraphics;Viewer;Qt;
diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
index ccb07b4f37fd..5b291d89eaf6 100644
--- a/pkgs/by-name/me/meshlab/package.nix
+++ b/pkgs/by-name/me/meshlab/package.nix
@@ -106,10 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./no-plist.patch
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteAll ${./meshlab.desktop} resources/linux/meshlab.desktop
-  '';
-
   cmakeFlags = cmakeFlagsDisallowDownload;
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
