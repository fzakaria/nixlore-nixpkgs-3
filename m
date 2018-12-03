From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] More KDE mirror touchups
Date: Mon, 03 Dec 2018 22:25:22 +0000
Message-ID: <51480.patch.43e5ef733282@nixpkgs.nixlore.dev>
In-Reply-To: <51480@nixpkgs.nixlore.dev>
References: <51480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51480/commits/43e5ef733282eafce4ef49f3f401eb4447428c8f
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The official one is a redirect to HTTPS anyways, so go directly to HTTPS
- Add China USTC for Asian users
- Swap Finland university from FTP to HTTP
---
 pkgs/build-support/fetchurl/mirrors.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 33d3f1f32c7a..ad921c82908a 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -70,15 +70,14 @@ rec {
     ftp://ftp.funet.fi/pub/mirrors/ftp.kernel.org/pub/
   ];
 
-  # Mirrors of ftp://ftp.kde.org/pub/kde/.
+  # Mirrors from https://download.kde.org/extra/download-mirrors.html
   kde = [
-    "http://download.kde.org/download.php?url="
+    "https://download.kde.org/download.php?url="
     https://ftp.gwdg.de/pub/linux/kde/
     https://mirrors.ocf.berkeley.edu/kde/
     http://mirrors.mit.edu/kde/
-    ftp://ftp.heanet.ie/mirrors/ftp.kde.org/
-    ftp://ftp.kde.org/pub/kde/
-    ftp://ftp.funet.fi/pub/mirrors/ftp.kde.org/pub/kde/
+    https://mirrors.ustc.edu.cn/kde/
+    http://ftp.funet.fi/pub/mirrors/ftp.kde.org/pub/kde/
   ];
 
   # Gentoo files.
