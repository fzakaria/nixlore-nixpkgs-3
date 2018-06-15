From: "Okina Matara" <okinan@chiru.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] lutris: Override WINE build to use wineWow
Date: Fri, 15 Jun 2018 18:19:22 +0000
Message-ID: <42075.patch.3a80414c76ed@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075/commits/3a80414c76ed25b9e397c4ed50b5542149d181be
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 7f821cb769e0..2832565b24d7 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -96,9 +96,11 @@ let
     bison flex
 
     # WINE
-    wine perl which p7zip gnused gnugrep psmisc cups lcms2 mpg123 cairo unixODBC
+    perl which p7zip gnused gnugrep psmisc cups lcms2 mpg123 cairo unixODBC
     samba4 sane-backends openldap opencl-headers ocl-icd
 
+    (wine.override { wineBuild = "wineWow"; })
+
     # ZDOOM
     soundfont-fluid bzip2 game-music-emu
   ] ++ qt5Deps
