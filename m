From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support npm 2.0 to build npm packages
Date: Thu, 15 Jan 2015 19:04:57 +0000
Message-ID: <5787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5787
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Some npm packages require npm 2.0 to build, and the npm version shipped with Node in NixOS is 1.4.9, so building such a npm package will fail (in my case I'm trying to build [SassDoc](https://www.npmjs.com/package/sassdoc) in version 2.0.0-rc.16).

I slightly modified [`build-node-package.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/build-node-package.nix) to allow injecting a custom npm (so we can pass `nodePackages.npm` to get npm 2.0 instead of the npm packaged with Node). Here's the patch:
``` patch
diff --git a/pkgs/development/web/nodejs/build-node-package.nix b/pkgs/development/web/nodejs/build-node-package.nix
index 8aae538..6408dc8 100644
--- a/pkgs/development/web/nodejs/build-node-package.nix
+++ b/pkgs/development/web/nodejs/build-node-package.nix
@@ -1,4 +1,4 @@
-{ stdenv, runCommand, nodejs, neededNatives}:
+{ stdenv, runCommand, nodejs, npm ? nodejs, neededNatives}:

 args @ { name, src, deps ? {}, peerDependencies ? [], flags ? [], preShellHook ? "",  postShellHook ? "", resolvedDeps ? {}, bin ? null, ... }:

@@ -161,7 +161,7 @@ let
       fi

       # Install package
-      (cd $HOME && npm --registry http://www.example.com --nodedir=${sources} install $src ${npmFlags})
+      (cd $HOME && ${npm}/bin/npm --registry http://www.example.com --nodedir=${sources} install $src ${npmFlags})

       runHook postBuild
     '';
```
I'm then building my package with the following script and expression:
``` sh
# build.sh
echo '["sassdoc"]' > packages.json
npm2nix packages.json packages.nix
nix-build sassdoc.nix
```
``` nix
# sassdoc.nix
let
  pkgs = import <nixpkgs> {};

  packages = pkgs.callPackage ./packages.nix {
    self = packages // {
      buildNodePackage = import <nixpkgs/pkgs/development/web/nodejs/build-node-package.nix> {
        inherit (pkgs) stdenv nodejs runCommand;
        inherit (pkgs.nodePackages) npm;

        # I don't know how to avoid repeating this from `pkgs/top-level/all-packages.nix`
        neededNatives = with pkgs;
          [ python ] ++ lib.optional (lib.elem system lib.platforms.linux) utillinux;
      };
    };
  };
in
  packages.sassdoc
```
It works fine, but I think Nix needs a more generic way to build Node packages requiring npm 2.0, that's why I'm opening this issue.

We can't make `nodePackages.npm` the default npm for all packages because `nodePackages.npm` itself _have_ to be installed with the npm provided by Node.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5787
