From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] grass: Fix Can't load GDAL library errors on darwin
Date: Fri, 13 Apr 2018 20:04:38 +0000
Message-ID: <38916.patch.b65181d78b61@nixpkgs.nixlore.dev>
In-Reply-To: <38916@nixpkgs.nixlore.dev>
References: <38916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38916/commits/b65181d78b61464966da493a635004fbc3161a70
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is required to pass this extra flag to the build to avoid trying to
dynamically load the library.
---
 pkgs/applications/gis/grass/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
index 8353bce1b847..3e0089efa6d0 100644
--- a/pkgs/applications/gis/grass/default.nix
+++ b/pkgs/applications/gis/grass/default.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation {
     "--with-blas"
   ];
 
+  # Otherwise a very confusing "Can't load GDAL library" error
+  makeFlags = stdenv.lib.optional stdenv.isDarwin "GDAL_DYNAMIC=";
+
   /* Ensures that the python script run at build time are actually executable;
    * otherwise, patchShebangs ignores them.  */
   postConfigure = ''
