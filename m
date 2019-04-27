From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pazi: generate the shell init files in advance
Date: Sat, 27 Apr 2019 14:40:01 +0000
Message-ID: <60324.patch.bdebcd183bdb@nixpkgs.nixlore.dev>
In-Reply-To: <60324@nixpkgs.nixlore.dev>
References: <60324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60324/commits/bdebcd183bdb80d70ff07cf04b43edea7fd8c112
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/pazi.nix  | 13 +++----------
 pkgs/tools/misc/pazi/default.nix |  7 +++++++
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/pazi.nix b/nixos/modules/programs/pazi.nix
index 0f26d6222d3e..fba2f7ac034a 100644
--- a/nixos/modules/programs/pazi.nix
+++ b/nixos/modules/programs/pazi.nix
@@ -4,11 +4,6 @@ with lib;
 
 let
   cfg = config.programs.pazi;
-  prg = config.programs;
-
-  initScript = shell: ''
-    eval $(${pkgs.pazi}/bin/pazi init ${shell})
-  '';
 in
 {
   options = {
@@ -28,10 +23,8 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.pazi ];
 
-    programs.bash.interactiveShellInit = initScript "bash";
-    programs.zsh.interactiveShellInit = mkIf prg.zsh.enable initScript "zsh";
-    programs.fish.interactiveShellInit = mkIf prg.fish.enable ''
-      ${pkgs.pazi}/bin/pazi init fish | source
-    '';
+    programs.bash.interactiveShellInit = "source ${pkgs.pazi}/share/pazi.bash";
+    programs.fish.interactiveShellInit = "source ${pkgs.pazi}/share/pazi.fish";
+    programs.zsh.interactiveShellInit = "source ${pkgs.pazi}/share/pazi.zsh";
   };
 }
diff --git a/pkgs/tools/misc/pazi/default.nix b/pkgs/tools/misc/pazi/default.nix
index 0e9ea7f0d868..5bd9f6457507 100644
--- a/pkgs/tools/misc/pazi/default.nix
+++ b/pkgs/tools/misc/pazi/default.nix
@@ -15,6 +15,13 @@ rustPlatform.buildRustPackage rec {
 
   cargoPatches = [ ./cargo-lock.patch ];
 
+  postInstall = ''
+    mkdir -p $out/share
+    $out/bin/pazi init bash > "$out/share/pazi.bash"
+    $out/bin/pazi init fish > "$out/share/pazi.fish"
+    $out/bin/pazi init zsh > "$out/share/pazi.zsh"
+  '';
+
   meta = with stdenv.lib; {
     description = "An autojump \"zap to directory\" helper";
     homepage = https://github.com/euank/pazi;
