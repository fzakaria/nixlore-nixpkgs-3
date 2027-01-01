From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-ffmpeg: remove duplicate patch
Date: Fri, 01 Jan 2027 04:46:48 +0000
Message-ID: <610048.patch.fb6340b12742@nixpkgs.nixlore.dev>
In-Reply-To: <610048@nixpkgs.nixlore.dev>
References: <610048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610048/commits/fb6340b12742c289d6da7c05eebe99fe3f634f0e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index bca16371e8ca..f5e07ef4e2f3 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -34,6 +34,9 @@ in
       "--extra-version=Jellyfin"
     ];
 
+    # included in debian/patches/0107-backport-fixes-by-comparing-n8.1.4-and-release-8.1.patch
+    patches = lib.filter (p: p.name or "" != "vulkan-headers-1.4.370-compat.patch") old.patches;
+
     postPatch = ''
       for file in $(cat debian/patches/series); do
         patch -p1 < debian/patches/$file
