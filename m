From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] kdeWrapper: assume empty path list by default
Date: Sun, 31 Jul 2016 14:49:52 +0000
Message-ID: <17402.patch.ab58794838d3@nixpkgs.nixlore.dev>
In-Reply-To: <17402@nixpkgs.nixlore.dev>
References: <17402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17402/commits/ab58794838d33b4426b81f2887d64f40e31fdf49
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kde-wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix b/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
index ea4d5acfa3b4..95f9cdcecb77 100644
--- a/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
+++ b/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
@@ -2,7 +2,7 @@
 
 drv:
 
-{ targets, paths }:
+{ targets, paths ? [] }:
 
 let
   env = kdeEnv drv paths;
