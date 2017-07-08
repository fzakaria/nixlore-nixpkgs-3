From: "Patrick Callahan" <pxcallahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: hide expected warnings during init on NixOS
Date: Sat, 08 Jul 2017 07:27:14 +0000
Message-ID: <27236.patch.d5684e320eca@nixpkgs.nixlore.dev>
In-Reply-To: <27236@nixpkgs.nixlore.dev>
References: <27236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27236/commits/d5684e320eca828da225a3f1ae2364a484b3b3af
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index c8d94a47be28..99c7775046f7 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -107,9 +107,19 @@ in
       # This happens before $__fish_datadir/config.fish sets fish_function_path, so it is currently
       # unset. We set it and then completely erase it, leaving its configuration to $__fish_datadir/config.fish
       set fish_function_path ${pkgs.fish-foreign-env}/share/fish-foreign-env/functions $__fish_datadir/functions
-      
+
+
+      # Here we prepare to filter out warnings about non-existent $PATH entries
+      # because NixOS uses them intentionally.
+      set -l warnings_filter_pattern '^set: Warning: \$PATH entry ".*" is not valid \(No such file or directory\)$'
+
+      # `fenv` should not attempt to modify $_, but it seems to do so when
+      # used to run the bash `source` builtin. We don't need to hear about it,
+      # either.
+      set warnings_filter_pattern $warnings_filter_pattern"|"'|^set: Tried to change the read-only variable “_”$'
+
       # source the NixOS environment config
-      fenv source ${config.system.build.setEnvironment}
+      fenv source ${config.system.build.setEnvironment} ^| string match -rv $warnings_filter_pattern
 
       # clear fish_function_path so that it will be correctly set when we return to $__fish_datadir/config.fish
       set -e fish_function_path
