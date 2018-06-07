From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] gnome3: don't re-define lib.versions.majorMinor and implement fetchGnomeSource
Date: Thu, 07 Jun 2018 11:24:12 +0000
Message-ID: <41627.patch.af1b4f497283@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627/commits/af1b4f497283ab3fd2418ba579ec0d3ba2c5fdd7
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
index d0c6558a611b..2568e01f6159 100644
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -15,7 +15,13 @@ let
 
   # Convert a version to branch (3.26.18 → 3.26)
   # Used for finding packages on GNOME mirrors
-  versionBranch = version: builtins.concatStringsSep "." (lib.take 2 (lib.splitString "." version));
+  versionBranch = lib.versions.majorMinor;
+
+  fetchGnomeSource = {pname, version, sha256, name ? "${pname}-${version}"}:
+    pkgs.fetchurl {
+      inherit sha256;
+      url = "mirror://gnome/sources/${pname}/${versionBranch version}/${name}.tar.xz";
+    };
 
   updateScript = callPackage ./update.nix { };
 
