From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] compton-git: Remove DRM option
Date: Sat, 18 May 2019 16:52:49 +0000
Message-ID: <61681.patch.6bcd22083020@nixpkgs.nixlore.dev>
In-Reply-To: <61681@nixpkgs.nixlore.dev>
References: <61681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61681/commits/6bcd22083020ab642d686e2c787119d2a629e4eb
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's deprecated and shouldn't be used.
https://github.com/yshui/compton/pull/130/files#r285505456
---
 pkgs/applications/window-managers/compton/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/window-managers/compton/default.nix b/pkgs/applications/window-managers/compton/default.nix
index c7270f0eadcd..3b357edd607b 100644
--- a/pkgs/applications/window-managers/compton/default.nix
+++ b/pkgs/applications/window-managers/compton/default.nix
@@ -97,7 +97,6 @@ let
     NIX_CFLAGS_COMPILE = [ "-fno-strict-aliasing" ];
 
     mesonFlags = [
-      "-Dvsync_drm=true"
       "-Dnew_backends=true"
       "-Dbuild_docs=true"
     ];
