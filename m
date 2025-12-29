From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] change to dash
Date: Mon, 29 Dec 2025 02:05:55 +0000
Message-ID: <474939.patch.908d5caff434@nixpkgs.nixlore.dev>
In-Reply-To: <474939@nixpkgs.nixlore.dev>
References: <474939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474939/commits/908d5caff4343b00da9ac00e98abefc2fbf95b16
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 0623ae6fdaeb..10a090e1a55b 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -222,7 +222,7 @@ in
   config = lib.mkIf cfg.shell.enable {
 
     # Set this here so its enabled only when shell support is enabled
-    environment.binsh = lib.mkDefault "${pkgs.bashInteractive}/bin/sh";
+    environment.binsh = lib.mkDefault "${pkgs.dash}/bin/dash";
 
     # Set session variables in the shell as well. This is usually
     # unnecessary, but it allows changes to session variables to take
