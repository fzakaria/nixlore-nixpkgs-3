From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] plasma-desktop: don't move files
Date: Wed, 21 Oct 2015 14:31:21 +0000
Message-ID: <10514.patch.4554a2f6694b@nixpkgs.nixlore.dev>
In-Reply-To: <10514@nixpkgs.nixlore.dev>
References: <10514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10514/commits/4554a2f6694b8c054d4b00202ac11934fa294ef6
X-GitHub-Login: aborsu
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
