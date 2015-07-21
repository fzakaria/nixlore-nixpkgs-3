From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix #7272 - Allow users to override importsArgs in eval-config.nix.
Date: Tue, 21 Jul 2015 21:06:45 +0000
Message-ID: <8932.patch.53165709a15b@nixpkgs.nixlore.dev>
In-Reply-To: <8932@nixpkgs.nixlore.dev>
References: <8932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8932/commits/53165709a15b2066dbe3f42f960908dc8de572a9
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix           | 4 ++--
 nixos/lib/eval-config.nix | 5 ++++-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index ea600127617b..47151097a52e 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -20,7 +20,7 @@ rec {
                 , # This should only be used for special arguments that need to be evaluated
                   # when resolving module structure (like in imports). For everything else,
                   # there's _module.args.
-                  specialArgs ? {}
+                  importsArgs ? {}
                 , # This would be remove in the future, Prefer _module.args option instead.
                   args ? {}
                 , # This would be remove in the future, Prefer _module.check option instead.
@@ -55,7 +55,7 @@ rec {
         };
       };
 
-      closed = closeModules (modules ++ [ internalModule ]) (specialArgs // { inherit config options; lib = import ./.; });
+      closed = closeModules (modules ++ [ internalModule ]) (importsArgs // { inherit config options; lib = import ./.; });
 
       # Note: the list of modules is reversed to maintain backward
       # compatibility with the old module system.  Not sure if this is
diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 97cb85a957f6..bcc50b1de8b8 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -17,6 +17,9 @@
   baseModules ? import ../modules/module-list.nix
 , # !!! See comment about args in lib/modules.nix
   extraArgs ? {}
+, # !!! See comment in lib/modules.nix
+  # This are attributes which are used for importing modules.
+  importsArgs ? {}
 , modules
 , # !!! See comment about check in lib/modules.nix
   check ? true
@@ -47,7 +50,7 @@ in rec {
     inherit prefix check;
     modules = modules ++ extraModules ++ baseModules ++ [ pkgsModule ];
     args = extraArgs;
-    specialArgs = { modulesPath = ../modules; };
+    importsArgs = { modulesPath = ../modules; } // importsArgs;
   }) config options;
 
   # These are the extra arguments passed to every module.  In
