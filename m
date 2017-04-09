From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] users-groups service: make shell a package or a string path
Date: Sun, 09 Apr 2017 23:40:04 +0000
Message-ID: <24786.patch.81fad5ab2894@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786/commits/81fad5ab28945477e004ea8820b5b2db392b92ea
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/utils.nix                   | 6 +++---
 nixos/modules/config/users-groups.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 1ef915d40612..3b86be78e02c 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -21,8 +21,8 @@ rec {
   toShellPath = shell:
     if types.shellPackage.check shell then
       "/run/current-system/sw${shell.shellPath}"
-    else if types.package.check shell then
-      throw "${shell} is not a shell package"
+    else if types.stringPath.check shell then
+      shell
     else
-      shell;
+      throw "${shell} is not a shell package";
 }
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 57e4940378ba..f9ccc9e47bdb 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -117,7 +117,7 @@ let
       };
 
       shell = mkOption {
-        type = types.either types.shellPackage types.path;
+        type = types.either types.shellPackage types.stringPath;
         default = pkgs.nologin;
         defaultText = "pkgs.nologin";
         example = literalExample "pkgs.bashInteractive";
