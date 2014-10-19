From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add user.resourceFiles to create files in the home directory.
Date: Sun, 19 Oct 2014 17:50:59 +0000
Message-ID: <4594.patch.850aeed25310@nixpkgs.nixlore.dev>
In-Reply-To: <4594@nixpkgs.nixlore.dev>
References: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594/commits/850aeed25310fbce23454636b0a2c58e970429c6
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixup/modules/module-list.nix        |  1 +
 nixup/modules/user/resourceFiles.nix | 94 ++++++++++++++++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 nixup/modules/user/resourceFiles.nix

diff --git a/nixup/modules/module-list.nix b/nixup/modules/module-list.nix
index 337c6771c17e..e1ff51d9a629 100644
--- a/nixup/modules/module-list.nix
+++ b/nixup/modules/module-list.nix
@@ -1,4 +1,5 @@
 [ ./user/activation.nix
   ./user/build.nix
+  ./user/resourceFiles.nix
   ./nixpkgs.nix
 ]
\ No newline at end of file
diff --git a/nixup/modules/user/resourceFiles.nix b/nixup/modules/user/resourceFiles.nix
new file mode 100644
index 000000000000..aafe402654d4
--- /dev/null
+++ b/nixup/modules/user/resourceFiles.nix
@@ -0,0 +1,94 @@
+{ config, lib, ... }:
+
+with lib;
+
+let
+  pkgs = config.nixpkgs.pkgs;
+in
+
+{
+  options = {
+    user.resourceFiles = mkOption rec {
+      default = {};
+      type = types.loaOf (types.submodule options);
+      example = literalExample ''
+        [ { target = ".ssh/config";
+            text = "
+              Host home.my-domain.name
+              User seti
+            ";
+          }
+          { target = ".gitconfig";
+            source = ./gitconfig;
+          }
+        ]
+      '';
+      description = ''
+        Set of files that have to be linked in the home directory.
+      '';
+
+      options = { name, config, ... }: {
+        options = {
+          enable = mkOption {
+            type = types.bool;
+            default = true;
+            description = ''
+              Whether this <filename>~/.</filename> file should be generated.  This
+              option allows specific <filename>~/.</filename> files to be disabled.
+            '';
+          };
+
+          target = mkOption {
+            type = types.str;
+            description = ''
+              Name of symlink (relative to <filename>~/.</filename>).
+              Defaults to the attribute name.
+            '';
+          };
+
+          text = mkOption {
+            default = null;
+            type = types.nullOr types.lines;
+            description = "Text of the file.";
+          };
+
+          source = mkOption {
+            type = types.path;
+            description = "Path of the source file.";
+          };
+
+          setupScript = mkOption {
+            type = types.lines;
+            internal = true;
+            description = "Shell script code to produce the resource file.";
+          };
+        };
+
+        config = {
+          target = mkDefault name;
+          source = mkIf (config.text != null)
+            (mkDefault (config.pkgs.writeText "homeDir-${name}" config.text));
+
+          setupScript = mkDefault ''
+            target="$HOME/${config.target}"
+            mkdir -p $(dirname $target)
+            if test -e $target -a \! -L $target; then
+              mv $target $target.backup
+            fi
+            ln -sf "${config.source}" $target
+          '';
+        };
+      };
+
+    };
+  };
+
+  config = {
+
+    user.activationScripts.resourceFiles = ''
+      echo "Setting up resource files ..."
+
+      ${concatMapStringsSep "\n" (rc: rc.setupScript) (attrValues config.user.resourceFiles)}
+    '';
+  };
+}
