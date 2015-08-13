From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos module for accepting licenses
Date: Thu, 13 Aug 2015 13:10:01 +0000
Message-ID: <9234.patch.0b95a55e7f37@nixpkgs.nixlore.dev>
In-Reply-To: <9234@nixpkgs.nixlore.dev>
References: <9234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9234/commits/0b95a55e7f37817acf5c2ae5ff5d156e53b7858c
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A general module where nixpkgs related licenses can be accepted.
The module also helps to documents the available options.

For example, the "allowUnfree" nixpkgs option can now be accepted
by the following configuration in the "nixos/configuration.nix".
  nixpkgs = {
    licenses = {
      allowUnfree = true;
    };
  };

The module also fixes the issue of passing "allowUnfree=true" to
the i686 package tree within x86_64 systems.

NOTE: The module only affects the evaluation of the system wide
      configuration. User initiated "nix-env" commands are not in-
      fluenced. A future "nixuser" program will take care of that.
---
 nixos/lib/eval-config.nix              |  5 ----
 nixos/modules/misc/extra-arguments.nix |  2 +-
 nixos/modules/misc/licenses.nix        | 40 ++++++++++++++++++++++++++
 nixos/modules/module-list.nix          |  1 +
 4 files changed, 42 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/misc/licenses.nix

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 97cb85a957f6..8f965260cf95 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -52,11 +52,6 @@ in rec {
 
   # These are the extra arguments passed to every module.  In
   # particular, Nixpkgs is passed through the "pkgs" argument.
-  # FIXME: we enable config.allowUnfree to make packages like
-  # nvidia-x11 available. This isn't a problem because if the user has
-  # ‘nixpkgs.config.allowUnfree = false’, then evaluation will fail on
-  # the 64-bit package anyway. However, it would be cleaner to respect
-  # nixpkgs.config here.
   extraArgs = extraArgs_ // {
     inherit modules baseModules;
   };
diff --git a/nixos/modules/misc/extra-arguments.nix b/nixos/modules/misc/extra-arguments.nix
index 02ac6e7a59dc..25949fb99fea 100644
--- a/nixos/modules/misc/extra-arguments.nix
+++ b/nixos/modules/misc/extra-arguments.nix
@@ -4,7 +4,7 @@
   _module.args = {
     pkgs_i686 = import ../../.. {
       system = "i686-linux";
-      config.allowUnfree = true;
+      config.allowUnfree = config.nixpkgs.licenses.allowUnfree;
     };
 
     utils = import ../../lib/utils.nix pkgs;
diff --git a/nixos/modules/misc/licenses.nix b/nixos/modules/misc/licenses.nix
new file mode 100644
index 000000000000..cc55953ad8ae
--- /dev/null
+++ b/nixos/modules/misc/licenses.nix
@@ -0,0 +1,40 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.nixpkgs.licenses;
+
+in
+
+{
+  options = {
+
+    nixpkgs.licenses = {
+
+      allowUnfree = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Allow all unfree licenses. If false packages with an
+          unfree license cannot be installed from nixpkgs.
+        '';
+      };
+
+    };
+
+  };
+
+
+  config = {
+
+    nixpkgs.config = {
+
+      allowUnfree = cfg.allowUnfree;
+
+    };
+
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 93d378aa95f8..e22cf20d5e39 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -49,6 +49,7 @@
   ./misc/extra-arguments.nix
   ./misc/ids.nix
   ./misc/lib.nix
+  ./misc/licenses.nix
   ./misc/locate.nix
   ./misc/meta.nix
   ./misc/nixpkgs.nix
