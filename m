From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Tue, 24 Sep 2019 20:38:25 +0000
Message-ID: <69318.c534737950@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534737950
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anton-Latukha Please read https://nixos.org/nixos/manual/#sec-option-definitions-delaying-conditionals, you'll notice eval is failing and it actually states there why what we're doing in this PR doesn't work. 

I do appreciate you making your own investigation of things, but TBH I'm not sure what the issue is here or what the bug is to fix. It has diverted largely from the initial bug report.
These days I already have a hard time keeping up with the tickets I'm involved in, or decided to be responsible for so you have to forgive me for not responding quickly.

From what I've been able to parse, we simply need a function to return an empty attrset and not a list.
So I think this is fine
```diff
diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index d791b387665..a75175c6e26 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -95,7 +95,9 @@ in {
 
     environment.systemPackages = [ cfg.package editorScript desktopApplicationFile ];
 
-    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "${editorScript}/bin/emacseditor");
+    environment.variables = optionalAttrs cfg.defaultEditor {
+      EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor";
+    };
   };
 
   meta.doc = ./emacs.xml;

```
