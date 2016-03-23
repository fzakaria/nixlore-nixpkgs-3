From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kwin: allow CMake to set RPATH during build
Date: Wed, 23 Mar 2016 14:15:00 +0000
Message-ID: <14160.patch.3ff6d0492a9f@nixpkgs.nixlore.dev>
In-Reply-To: <14160@nixpkgs.nixlore.dev>
References: <14160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14160/commits/3ff6d0492a9fa939f559580dc841239a8f75142c
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/plasma-5.5/kwin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/kde-5/plasma-5.5/kwin/default.nix b/pkgs/desktops/kde-5/plasma-5.5/kwin/default.nix
index 2e86068b486f..a09acb88aade 100644
--- a/pkgs/desktops/kde-5/plasma-5.5/kwin/default.nix
+++ b/pkgs/desktops/kde-5/plasma-5.5/kwin/default.nix
@@ -26,6 +26,7 @@ plasmaPackage {
     kwindowsystem plasma-framework qtdeclarative qtmultimedia qtx11extras
   ];
   patches = [ ./0001-qdiriterator-follow-symlinks.patch ];
+  cmakeFlags = [ "-DCMAKE_SKIP_BUILD_RPATH=OFF" ];
   postInstall = ''
     wrapQtProgram "$out/bin/kwin_x11"
     wrapQtProgram "$out/bin/kwin_wayland"
