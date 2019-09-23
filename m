From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.emacs: fx do not set EDITOR = [ ] in the else case
Date: Mon, 23 Sep 2019 19:54:08 +0000
Message-ID: <69318.patch.87caa08bbd0e@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318/commits/87caa08bbd0e172e8710347d1b0d855e27ff5e69
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts a slip in cc125810cb4f305c5bcee937648ff3704f13c472 commit
---
 nixos/modules/services/editors/emacs.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index d791b387665f..8650ecd64713 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -95,8 +95,10 @@ in {
 
     environment.systemPackages = [ cfg.package editorScript desktopApplicationFile ];
 
-    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "${editorScript}/bin/emacseditor");
-  };
+  } // (if cfg.defaultEditor then {
+    ## Touch EDITOR var only if `cfg.defaultEditor`
+    environment.variables.EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor";
+  } else {});
 
   meta.doc = ./emacs.xml;
 }
