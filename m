From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xrdp: allow for extra keymap files
Date: Wed, 24 Oct 2018 03:36:55 +0000
Message-ID: <48932.patch.98c63c7e6433@nixpkgs.nixlore.dev>
In-Reply-To: <48932@nixpkgs.nixlore.dev>
References: <48932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48932/commits/98c63c7e6433cbbd4fb8d5a4b6d96aa3b95ff4bf
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xrdp.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index b7dd1c5d99dd..6f1e82567bb8 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -32,6 +32,12 @@ let
     LANG=${config.i18n.defaultLocale}\
     LOCALE_ARCHIVE=${config.i18n.glibcLocales}/lib/locale/locale-archive
     ' $out/sesman.ini
+
+    ${concatStringsSep "\n"
+      (mapAttrsToList (outFilename: inFilePath: ''
+         ${pkgs.coreutils}/bin/cp -f "${inFilePath}" "$out/${outFilename}"
+        '') cfg.extraKeymapFiles)
+    }
   '';
 in
 {
@@ -91,6 +97,22 @@ in
         '';
       };
 
+      extraKeymapFiles = mkOption {
+        type = types.attrsOf types.path;
+        default = {};
+        example = literalExample ''
+          { "km-00000c0c.ini" = ./custom_km_files/km-00000c0c.ini;
+            "xrdp_keyboard.ini" = ./custom_km_files/xrdp_keyboard.ini;
+          }
+        '';
+        description = ''
+          Allow one to add some extra keymap files. Useful for machines with
+          non english keymaps. Those files are generated using the
+          <literal>/my/xrdp/prefix/sbin/xrdp-genkeymap</literal> utility. More info at:
+          <literal>https://www.mankier.com/8/xrdp-genkeymap</literal>.
+        '';
+      };
+
     };
   };
 
