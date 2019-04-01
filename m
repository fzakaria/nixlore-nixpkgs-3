From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk: disable hotspot os version check
Date: Mon, 01 Apr 2019 23:17:26 +0000
Message-ID: <58720.patch.15510bc0ef48@nixpkgs.nixlore.dev>
In-Reply-To: <58720@nixpkgs.nixlore.dev>
References: <58720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58720/commits/15510bc0ef485761816dabbecf23351fd8bb6235
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build on Linux 5.*
---
 pkgs/development/compilers/openjdk/8.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
index a3a0a9d59346..92c15b91a8c4 100644
--- a/pkgs/development/compilers/openjdk/8.nix
+++ b/pkgs/development/compilers/openjdk/8.nix
@@ -130,7 +130,7 @@ let
       "-lgtk-x11-2.0" "-lgio-2.0" "-lgnomevfs-2" "-lgconf-2"
     ];
 
-    buildFlags = [ "all" ];
+    buildFlags = [ "all" "DISABLE_HOTSPOT_OS_VERSION_CHECK=ok" ];
 
     doCheck = false; # fails with "No rule to make target 'y'."
 
