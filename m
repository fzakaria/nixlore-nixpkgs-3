From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] release: Disabling hydra builds of now non-existant bison versions
Date: Sun, 17 Feb 2013 22:56:52 +0000
Message-ID: <321.patch.d8fbcb7903fb@nixpkgs.nixlore.dev>
In-Reply-To: <321@nixpkgs.nixlore.dev>
References: <321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321/commits/d8fbcb7903fb933c6cd0620d2f132433220c2b14
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks the evaluation of stdenv-updates by hydra.
---
 pkgs/top-level/release.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 18bad093294c..5e0aeea2da68 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -34,9 +34,7 @@ with (import ./release-lib.nix);
   bc = all;
   binutils = linux;
   bind = linux;
-  bison23 = all;
-  bison24 = all;
-  bison25 = all;
+  bison26 = all;
   bitlbee = linux;
   bittorrent = linux;
   blender = linux;
