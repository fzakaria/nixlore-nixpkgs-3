From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/emacs: set VISUAL along with EDITOR
Date: Sat, 03 Feb 2018 22:50:17 +0000
Message-ID: <34570.patch.a1f5e8124b74@nixpkgs.nixlore.dev>
In-Reply-To: <34570@nixpkgs.nixlore.dev>
References: <34570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34570/commits/a1f5e8124b741b31f1d5d17856c90e9f1014f9e5
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/emacs.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index 2c5a0c4849ef..35fbdd918a09 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -80,9 +80,10 @@ in {
       # This is required so that GTK applications launched from Emacs
       # get properly themed:
       GTK_DATA_PREFIX = "${config.system.path}";
-    } // (if cfg.defaultEditor then {
-        EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor";
-      } else {});
+    } // mkIf cfg.defaultEditor {
+      EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor";
+      VISUAL = mkOverride 900 "${editorScript}/bin/emacseditor";
+    };
   };
 
   meta.doc = ./emacs.xml;
