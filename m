From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: Do not overwrite the inherited environment
Date: Mon, 24 Apr 2017 10:14:19 +0000
Message-ID: <25173.patch.331de85db570@nixpkgs.nixlore.dev>
In-Reply-To: <25173@nixpkgs.nixlore.dev>
References: <25173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25173/commits/331de85db570b631e5c0325cf959b0d2ecbb3017
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously fish would always set up the NixOS environment, shadowing the inherited environment.
This meant that stuff like

    nix-shell -p ... --run "fish"

as well as milder variants didn’t work at all.
---
 nixos/modules/programs/fish.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index a99c98e166dc..e800cc3279de 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -84,9 +84,12 @@ in
 
       set fish_function_path $fish_function_path ${pkgs.fish-foreign-env}/share/fish-foreign-env/functions
 
-      fenv source ${config.system.build.setEnvironment} > /dev/null ^&1
-      fenv source /etc/fish/foreign-env/shellInit > /dev/null
+      if not set -q __fish_nixos_environment_set
+        set -x __fish_nixos_environment_set
+        fenv source ${config.system.build.setEnvironment} > /dev/null ^&1
+      end
 
+      fenv source /etc/fish/foreign-env/shellInit > /dev/null
       ${cfg.shellInit}
 
       if status --is-login
