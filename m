From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tartube: move icon to spec-compliant location
Date: Thu, 17 Dec 2026 22:56:19 +0000
Message-ID: <603986.patch.b8b7701a92eb@nixpkgs.nixlore.dev>
In-Reply-To: <603986@nixpkgs.nixlore.dev>
References: <603986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603986/commits/b8b7701a92eb661a1bf146cff4d607e949282db5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tartube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tartube/package.nix b/pkgs/by-name/ta/tartube/package.nix
index fec79807d1fe..9f6130633d49 100644
--- a/pkgs/by-name/ta/tartube/package.nix
+++ b/pkgs/by-name/ta/tartube/package.nix
@@ -58,10 +58,10 @@ python3Packages.buildPythonApplication rec {
   '';
 
   postInstall = ''
-    mkdir -p $out/share/{man/man1,applications,pixmaps}
+    mkdir -p $out/share/{man/man1,applications,icons/hicolor/48x48/apps}
     cp pack/tartube.1 $out/share/man/man1
     cp pack/tartube.desktop $out/share/applications
-    cp pack/tartube.{png,xpm} $out/share/pixmaps
+    cp pack/tartube.png $out/share/icons/hicolor/48x48/apps
   '';
 
   doCheck = false;
