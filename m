From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] composer2nix and phpPackages.language-server: init at 5.4.6
Date: Mon, 25 Mar 2019 07:43:46 +0000
Message-ID: <58208.c476087259@nixpkgs.nixlore.dev>
In-Reply-To: <58208@nixpkgs.nixlore.dev>
References: <58208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58208#issuecomment-476087259
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the change to not have the derivation defined in php-packages.nix led to changes in default.nix that defines the derivation there instead.

And that file I've also changed to not import nixpkgs as well. So here's a diff of the default.nix.
```diff
diff --git a/pkgs/development/php-packages/language-server/default.nix b/pkgs/development/php-packages/language-server/default.nix
index 4808807f186..d839f377a77 100644
--- a/pkgs/development/php-packages/language-server/default.nix
+++ b/pkgs/development/php-packages/language-server/default.nix
@@ -1,46 +1,13 @@
-{ pkgs, buildComposerEnv, php, noDev ? true }:
+{pkgs ? import <nixpkgs> {
+    inherit system;
+  }, system ? builtins.currentSystem, noDev ? false}:
 
 let
-  langServerPkg = import ./php-packages.nix {
-    composerEnv = buildComposerEnv;
-    inherit (pkgs) fetchurl fetchgit fetchhg fetchsvn;
+  composerEnv = import ./composer-env.nix {
+    inherit (pkgs) stdenv writeTextFile fetchurl php unzip;
   };
-in buildComposerEnv.buildPackage rec {
-  inherit noDev;
-  inherit (langServerPkg) packages devPackages;
-
-  pname = "php-language-server";
-  version = "5.4.6";
-
-  src = ./.;
-
-  executable = true;
-  symlinkDependencies = false;
-
-  nativeBuildInputs = [ pkgs.makeWrapper ];
-
-  # We remove the symlink created for the bin path because the php file provided
-  # miss a shebang. So we'll just wrap it instead.
-  postInstall = ''
-    rm $out/bin
-    mkdir -p $out/bin
-    makeWrapper ${php}/bin/php $out/bin/${pname} \
-      --add-flags "$out/share/php/${pname}-${version}/vendor/bin/${pname}.php"
-
-    # Change permissions so we can write the stubs
-    chmod u+w $out/share/php/${pname}-${version}/vendor/felixfbecker/language-server/
-
-    # Generate the stubs file
-    composer run-script --working-dir=$out/share/php/${pname}-${version}/vendor/felixfbecker/language-server parse-stubs
-
-    # Remove the permissions we added
-    chmod u-w -R $out/share/php/${pname}-${version}/vendor/felixfbecker/language-server/
-  '';
-
-  meta = with pkgs.lib; {
-    description = "PHP Implementation of the VS Code Language Server Protocol";
-    license = licenses.isc;
-    homepage = https://github.com/felixfbecker/php-language-server;
-    maintainers = with maintainers; [ etu ];
-  };
-}
+in
+import ./php-packages.nix {
+  inherit composerEnv noDev;
+  inherit (pkgs) fetchurl fetchgit fetchhg fetchsvn;
+}
\ No newline at end of file
```
This derivation is fairly closed to the one generated in php-packages.nix, except from that I nedeed to add a postInstall for this package because of reasons.

Keep in mind that I put a generated file over the one submitted here to generate this diff. So the pluses are the ones from composer2nix and the minuses are my changes.
