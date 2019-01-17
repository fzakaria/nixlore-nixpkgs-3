From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3.removePackagesByName: fix filter reference
Date: Thu, 17 Jan 2019 19:49:56 +0000
Message-ID: <54204.patch.4fbde8bdb75e@nixpkgs.nixlore.dev>
In-Reply-To: <54204@nixpkgs.nixlore.dev>
References: <54204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54204/commits/4fbde8bdb75e9db2a3cb120112453843231e3358
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
index 8905b95a562e..8d75797516d3 100644
--- a/pkgs/desktops/gnome-3/default.nix
+++ b/pkgs/desktops/gnome-3/default.nix
@@ -17,7 +17,7 @@ lib.makeScope pkgs.newScope (self: with self; {
       pkgName = drv: (builtins.parseDrvName drv.name).name;
       namesToRemove = map pkgName packagesToRemove;
     in
-      filter (x: !(builtins.elem (pkgName x) namesToRemove)) packages;
+      lib.filter (x: !(builtins.elem (pkgName x) namesToRemove)) packages;
 
   maintainers = with pkgs.lib.maintainers; [ lethalman jtojnar hedning ];
 
