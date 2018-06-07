From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] gnome3: make some refinements to fetchGnomeSource
Date: Thu, 07 Jun 2018 11:24:13 +0000
Message-ID: <41627.patch.e3d99782e02b@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627/commits/e3d99782e02bd8aaa0dcbd5e314e024282823b0e
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
index 2568e01f6159..4f4e371cca7d 100644
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -17,10 +17,13 @@ let
   # Used for finding packages on GNOME mirrors
   versionBranch = lib.versions.majorMinor;
 
-  fetchGnomeSource = {pname, version, sha256, name ? "${pname}-${version}"}:
+  fetchGnomeSource = {pname, version, sha256, name ? "${pname}-${version}", shortenVersion ? true}:
+    let
+      shortVersion = if shortenVersion then versionBranch version else version;
+    in
     pkgs.fetchurl {
       inherit sha256;
-      url = "mirror://gnome/sources/${pname}/${versionBranch version}/${name}.tar.xz";
+      url = "mirror://gnome/sources/${pname}/${shortVersion}/${name}.tar.xz";
     };
 
   updateScript = callPackage ./update.nix { };
