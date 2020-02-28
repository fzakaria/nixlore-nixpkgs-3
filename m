From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix OfBorg CI
Date: Fri, 28 Feb 2020 23:29:47 +0000
Message-ID: <81334.c592776392@nixpkgs.nixlore.dev>
In-Reply-To: <81334@nixpkgs.nixlore.dev>
References: <81334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81334#issuecomment-592776392
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on a patch that looks slightly different (and also enables manpage generation), if you want to lift anything from it before merge:

patch
```diff
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d0af64c5986..efb6e6d850e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -634,6 +634,33 @@ self: super: {
     '';
   });
 
+  ShellCheck = overrideCabal super.ShellCheck (drv: {
+    buildTools = [ pkgs.pandoc ];
+    patches = [
+      # ShellCheck 0.7.0 is incompatible with Cabal 3.x. Use the patch that
+      # added support to master, remove the broken Setup.hs, and generate
+      # manpages.
+      # https://github.com/koalaman/shellcheck/issues/1778
+      (pkgs.fetchpatch {
+        url =
+          "https://github.com/koalaman/shellcheck/commit/2c026f1ec7c205c731ff2a0ccd85365f37245758.patch";
+        sha256 = "16rscpl8ddly1pzv745wdl3b5m2v5c1yvcbdvzbpmksar7mnqz7h";
+        includes = [ "ShellCheck.cabal" ];
+      })
+    ];
+    postPatch = ''
+      rm Setup.hs
+    '';
+    # fetchpatch cannot create files, so fetch the `manpage` shell script, in
+    # order to generate manpages.
+    postBuild = (pkgs.fetchurl {
+      url =
+        "https://raw.githubusercontent.com/koalaman/shellcheck/2c026f1ec7c205c731ff2a0ccd85365f37245758/manpage";
+      sha256 = "1yg8i4xhkh0nh5m9753lqna93a8irk8azwyl0yjyq1rs72w8zsfr";
+      executable = true;
+    });
+  });
+
   # Build the latest git version instead of the official release. This isn't
   # ideal, but Chris doesn't seem to make official releases any more.
   structured-haskell-mode = overrideCabal super.structured-haskell-mode (drv: {
```
Otherwise, LGTM:
```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/81334
1 package marked as broken and skipped:
shellinabox

2 package built:
nix-info-tested shellcheck
```
