From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add node.js to nixpkgs manual's "Support for specific programming languages" section
Date: Mon, 19 Sep 2016 20:54:20 +0000
Message-ID: <18609.c248123343@nixpkgs.nixlore.dev>
In-Reply-To: <18609@nixpkgs.nixlore.dev>
References: <18609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18609#issuecomment-248123343
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once I've added it to `doc/default.nix`, how can I actually generate the XML?

``` gitdiff
diff --git a/doc/default.nix b/doc/default.nix
index f4f467b..03134cf 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -61,6 +61,10 @@ pkgs.stdenv.mkDerivation {
       outputFile = "languages-frameworks/idris.xml";
     }
   + toDocbook {
+      inputFile = ../pkgs/development/node-packages/README.md;
+      outputFile = "languages-frameworks/node.xml";
+    }
+  + toDocbook {
       inputFile = ../pkgs/development/r-modules/README.md;
       outputFile = "languages-frameworks/r.xml";
     }
```
