From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-ffmpeg: remove duplicate patch
Date: Fri, 01 Jan 2027 13:46:03 +0000
Message-ID: <610048.c8282367814@nixpkgs.nixlore.dev>
In-Reply-To: <610048@nixpkgs.nixlore.dev>
References: <610048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610048#issuecomment-8282367814
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course you can use fetchpatch, that's what ffmpeg's `generic.nix` does.
```diff
diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index 073fb3ae1091..b5f9c25e5aed 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,6 +1,7 @@
 {
   ffmpeg_8-full,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
 }:
 
@@ -36,7 +37,12 @@ in
 
     patches = old.patches ++ [
       # revert vulkan-headers change we already apply to all ffmpegs
-      ./revert-duplicate-change.patch
+      (fetchpatch2 {
+        name = "revert-vulkan-headers-1.4.370-compat.patch";
+        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/8538c65284488a4d6fb16e1a2f1624269b98e7bc";
+        revert = true;
+        hash = "sha256-UFXlH8BLgtJfPsvtIvwwFhSXAIXHD6zehNLz3Ogfc5w=";
+      })
     ];
 
     postPatch = ''
```
