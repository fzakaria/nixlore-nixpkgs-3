From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] autojump: autoload when programs.autojump.enable is set.
Date: Fri, 05 Apr 2019 08:56:53 +0000
Message-ID: <58999.patch.3cd93965237d@nixpkgs.nixlore.dev>
In-Reply-To: <58999@nixpkgs.nixlore.dev>
References: <58999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58999/commits/3cd93965237d220fd614a646142eadcd5bd6364e
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd8ffef01b4629980bb77e33a20c24c236ac41be)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 nixos/modules/programs/autojump.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/autojump.nix b/nixos/modules/programs/autojump.nix
index 9fc8382a7541..3a8feec4bb45 100644
--- a/nixos/modules/programs/autojump.nix
+++ b/nixos/modules/programs/autojump.nix
@@ -3,15 +3,10 @@
 with lib;
 
 let
-
   cfg = config.programs.autojump;
-
+  prg = config.programs;
 in
-
 {
-
-  ###### interface
-
   options = {
     programs.autojump = {
 
@@ -30,5 +25,9 @@ in
   config = mkIf cfg.enable {
     environment.pathsToLink = [ "/share/autojump" ];
     environment.systemPackages = [ pkgs.autojump ];
+
+    programs.bash.interactiveShellInit = "source ${pkgs.autojump}/share/autojump/autojump.bash"; 
+    programs.zsh.interactiveShellInit = mkIf prg.zsh.enable "source ${pkgs.autojump}/share/autojump/autojump.zsh";
+    programs.fish.interactiveShellInit = mkIf prg.fish.enable "source ${pkgs.autojump}/share/autojump/autojump.fish";
   };
 }
