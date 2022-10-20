From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs doesn't patch files with dos newlines
Date: Thu, 20 Oct 2022 17:55:00 +0000
Message-ID: <8317.c1285935589@nixpkgs.nixlore.dev>
In-Reply-To: <8317@nixpkgs.nixlore.dev>
References: <8317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8317#issuecomment-1285935589
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it's not a problem anymore

```diff
diff --git a/pkgs/test/patch-shebangs/default.nix b/pkgs/test/patch-shebangs/default.nix
index 5c49787eee3..7ae2b74664f 100644
--- a/pkgs/test/patch-shebangs/default.nix
+++ b/pkgs/test/patch-shebangs/default.nix
@@ -16,6 +16,20 @@ let
       };
     };
 
+    dos-newlines = stdenv.mkDerivation {
+      name         = "dos-newlines";
+      dontUnpack = true;
+      installPhase = ''
+        mkdir -p $out/bin
+        echo "#!/bin/sh" > $out/bin/test
+        printf "echo -n hello\r\n" >> $out/bin/test
+        chmod +x $out/bin/test
+      '';
+      passthru = {
+        assertion = "grep -v '^#!/bin/sh' $out/bin/test > /dev/null";
+      };
+    };
+
     ignores-nix-store = stdenv.mkDerivation {
       name = "ignores-nix-store";
       dontUnpack = true;
@@ -31,7 +45,7 @@ let
     };
   };
 in runCommand "patch-shebangs-test" {
-  passthru = { inherit (tests) bad-shebang ignores-nix-store; };
+  passthru = { inherit (tests) bad-shebang ignores-nix-store dos-newlines; };
   meta.platforms = lib.platforms.all;
 } ''
   validate() {
```
