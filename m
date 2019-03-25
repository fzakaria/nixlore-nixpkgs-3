From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] composer2nix and phpPackages.language-server: init at 5.4.6
Date: Mon, 25 Mar 2019 07:38:24 +0000
Message-ID: <58208.c476085993@nixpkgs.nixlore.dev>
In-Reply-To: <58208@nixpkgs.nixlore.dev>
References: <58208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58208#issuecomment-476085993
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar The second big thing I've done to the generated files is to change a bit how the php-packages.nix file looks, because it did the build of the package in there which I found inconvenient. So I moved to define the derivation in default.nix instead.

Here's a diff of that file:
```diff
diff --git a/pkgs/development/php-packages/language-server/php-packages.nix b/pkgs/development/php-packages/language-server/php-packages.nix
index a6629d15fc6..1dee7256ef9 100644
--- a/pkgs/development/php-packages/language-server/php-packages.nix
+++ b/pkgs/development/php-packages/language-server/php-packages.nix
@@ -1,4 +1,4 @@
-{ composerEnv, fetchurl, fetchgit ? null, fetchhg ? null, fetchsvn ? null }:
+{composerEnv, fetchurl, fetchgit ? null, fetchhg ? null, fetchsvn ? null, noDev ? false}:
 
 let
   packages = {
@@ -174,6 +174,12 @@ let
     };
   };
   devPackages = {};
-in {
-  inherit packages devPackages;
-}
+in
+composerEnv.buildPackage {
+  inherit packages devPackages noDev;
+  name = "felixfbecker-language-server";
+  src = ./.;
+  executable = true;
+  symlinkDependencies = false;
+  meta = {};
+}
\ No newline at end of file
```

Keep in mind that I put a generated file over the one submitted here to generate this diff. So the pluses are the ones from composer2nix and the minuses are my changes.
