From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:54:56 +0000
Message-ID: <8881.patch.5bf9cfe82fb0@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/5bf9cfe82fb02c8d1e6029b0c09d1b1d464e781b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/patches.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/patches.nix b/pkgs/development/interpreters/ruby/patches.nix
index 0cc477c991ef..0a9783fda4fc 100644
--- a/pkgs/development/interpreters/ruby/patches.nix
+++ b/pkgs/development/interpreters/ruby/patches.nix
@@ -5,7 +5,7 @@
 let
 
   patchUsrBinEnv = writeScript "path-usr-bin-env" ''
-    #!/bin/sh
+    #! ${stdenv.shell}
     echo "==================="
     find "$1" -type f -name "*.rb" | xargs sed -i "s@/usr/bin/env@$(type -p env)@g"
     find "$1" -type f -name "*.mk" | xargs sed -i "s@/usr/bin/env@$(type -p env)@g"
@@ -60,7 +60,7 @@ in
     '';
     buildInputs = [ python ];
     NIX_POST_EXTRACT_FILES_HOOK = writeScript "patch-scons" ''
-      #!/bin/sh
+      #! ${stdenv.shell}
       for i in `find "$1" -name scons`
       do
           sed -i -e "s@/usr/bin/env@$(type -p env)@g" $i
