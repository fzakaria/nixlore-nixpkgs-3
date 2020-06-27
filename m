From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Sat, 27 Jun 2020 23:33:06 +0000
Message-ID: <86169.rc446578862@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc445541750@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc445541750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r446578862
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopass-ui/node-composition.nix b/pkgs/applications/misc/gopass-ui/node-composition.nix
> @@ -0,0 +1,17 @@
> [...]
> +    inherit system;
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-12_x"}:
> +
> +let
> +  nodeEnv = import ../../../development/node-packages/node-env.nix {
> +    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;
> +    inherit nodejs;
> +    libtool = if pkgs.stdenv.isDarwin then pkgs.darwin.cctools else null;

Here's what I would try first:

```diff


diff --git a/pkgs/applications/misc/gopass-ui/default.nix b/pkgs/applications/misc/gopass-ui/default.nix
index 6ecb0aa1bd6..f82c6aa3945 100644
--- a/pkgs/applications/misc/gopass-ui/default.nix
+++ b/pkgs/applications/misc/gopass-ui/default.nix
@@ -23,6 +23,7 @@
 , python2
 , utillinux
 , darwin
+, xcbuild
 , bash
 } @ args:
 
@@ -51,7 +52,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     electron_7
-  ];
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [ xcbuild darwin.DarwinTools ];
 
   buildPhase = ''
     dev_node_modules="${nodeDeps}/lib/node_modules/gopass-ui/node_modules"
diff --git a/pkgs/applications/misc/gopass-ui/node-dependencies.nix b/pkgs/applications/misc/gopass-ui/node-dependencies.nix
index cbe810936c7..7fa458ee8e4 100644
--- a/pkgs/applications/misc/gopass-ui/node-dependencies.nix
+++ b/pkgs/applications/misc/gopass-ui/node-dependencies.nix
@@ -42,7 +42,7 @@ let
   buildInputs = [
     # Patching various `package.json` files.
     jq
-  ];
+  ] ++ stdenv.lib.optionals stdenv.isDarwin [ xcbuild darwin.DarwinTools ];
 
   preRebuild = ''
     post_install_package_scripts_remove() {


```
