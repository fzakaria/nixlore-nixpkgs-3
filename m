From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] plasma-desktop: don't move files
Date: Fri, 30 Oct 2015 21:47:44 +0000
Message-ID: <10731.patch.fda04aaaa3cf@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/fda04aaaa3cf51f2f8567a2a7b8b8b093eff1c6a
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.4/plasma-desktop/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix b/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
index 6c9e45212c08..211bf5a355ec 100644
--- a/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
+++ b/pkgs/desktops/plasma-5.4/plasma-desktop/default.nix
@@ -45,14 +45,6 @@ plasmaPackage rec {
     "-DSynaptics_INCLUDE_DIRS=${xf86inputsynaptics}/include/xorg"
   ];
   postInstall = ''
-    # These files are installed in the wrong location.
-    cd "$out/share/plasma/plasmoids/org.kde.desktopcontainment/contents"
-    mv "code/LayoutManager.js" "ui/LayoutManager.js"
-    cd "$out/share/plasma/plasmoids/org.kde.panel/contents"
-    mv "code/LayoutManager.js" "ui/LayoutManager.js"
-
-    cd "$NIX_BUILD_TOP"
-
     wrapQtProgram "$out/bin/kaccess"
     wrapQtProgram "$out/bin/solid-action-desktop-gen"
     wrapQtProgram "$out/bin/knetattach"
