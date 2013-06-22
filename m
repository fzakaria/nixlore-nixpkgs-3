From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/47] Update release-emacs.nix for nicer display in hydra.
Date: Sat, 22 Jun 2013 00:04:51 +0000
Message-ID: <664.patch.0035dbdaca72@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/0035dbdaca7204879598c449a4ef979ddacf64b0
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Don't display the -${system} prefix
- Map lowPrio over all legacy emacs packages

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/emacs-packages.nix |  8 ++++----
 pkgs/top-level/release-emacs.nix  | 20 ++++----------------
 2 files changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 2e9a2fb4719e..8df5bb276c64 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -7,10 +7,10 @@ let
     inherit stdenv;
     inherit emacs;
   };
-  # Legacy emacs packages (not yet built via package.el)
-  otherPackages = rec {
-    inherit (pkgs.lib) lowPrio hiPrio;
-
+  # Legacy emacs packages (not yet built via package.el). lowPrio
+  # because there might be newer releases in the generated package
+  # list.
+  otherPackages = pkgs.lib.mapAttrs (name: value: pkgs.lib.lowPrio value) {
     autoComplete = callPackage ../applications/editors/emacs-modes/auto-complete { };
     bbdb = callPackage ../applications/editors/emacs-modes/bbdb { };
     cedet = callPackage ../applications/editors/emacs-modes/cedet { };
diff --git a/pkgs/top-level/release-emacs.nix b/pkgs/top-level/release-emacs.nix
index 24eae1d9142b..ede0ecfda317 100644
--- a/pkgs/top-level/release-emacs.nix
+++ b/pkgs/top-level/release-emacs.nix
@@ -7,21 +7,9 @@
 
   Hydra can be installed with "nix-env -i hydra".
 */
-{ supportedSystems ? [ "x86_64-linux" "i686-linux" "x86_64-darwin" "x86_64-freebsd" "i686-freebsd" ]
-, nixpkgs ? { outPath = (import ./all-packages.nix {}).lib.cleanSource ../..; revCount = 1234; shortRev = "abcdef"; }}:
 
-with (import ./release-lib.nix { inherit supportedSystems;});
 let
-  jobsForDerivations = attrset: pkgs.lib.attrsets.listToAttrs
-    (map
-      (name: { inherit name;
-               value = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };})
-      (builtins.attrNames
-        (pkgs.lib.attrsets.filterAttrs
-          (n: v: (v.type or null) == "derivation")
-          attrset)));
-
-in
-(mapTestOn rec {
-  emacs24Packages = jobsForDerivations pkgs.emacs24Packages;
-})
+  pkgs = import <nixpkgs> {};
+in {
+  emacs24 = pkgs.emacs24Packages;
+}
