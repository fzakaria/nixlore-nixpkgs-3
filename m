From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisp-ffi: init at git 2014-11-03
Date: Thu, 12 Nov 2015 19:34:33 +0000
Message-ID: <10984.c156210627@nixpkgs.nixlore.dev>
In-Reply-To: <10984@nixpkgs.nixlore.dev>
References: <10984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10984#issuecomment-156210627
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I'm trying but gets a strange error:

```
$ nix-build -A emacs24PackagesNg.elisp-ffi
these derivations will be built:
  /nix/store/1idhfzwwm2pgi88mq7i8v3c5saham865-emacs-elisp-ffi-git-2014-11-03.drv
building path(s) ‘/nix/store/pd0apin88sx4rjwsc5sq58lqlmrjjzxq-emacs-elisp-ffi-git-2014-11-03’
unpacking sources
unpacking source archive /nix/store/h680dwbrimdcpm89g6hn85k08bb4s26p-elisp-ffi-eb3d826d68ace9f9a41515ab3820376c0d141634-src
source root is elisp-ffi-eb3d826d68ace9f9a41515ab3820376c0d141634-src
patching sources
configuring
no configure script, doing nothing
building
g++ -std=c++11 -Wall -O2    ffi-glue.cc  -ldl -lffi -lstdc++ -o ffi-glue

;;; elisp-ffi-git

/tmp/nix-build-emacs-elisp-ffi-git-2014-11-03.drv-0/elisp-ffi-eb3d826d68ace9f9a41515ab3820376c0d141634-src/ffi-tests.el -> /tmp/nix-build-emacs-elisp-ffi-git-2014-11-03.drv-0/elisp-ffi-git89PeO/elisp-ffi-git-2014-11-03/ffi-tests.el
/tmp/nix-build-emacs-elisp-ffi-git-2014-11-03.drv-0/elisp-ffi-eb3d826d68ace9f9a41515ab3820376c0d141634-src/ffi.el -> /tmp/nix-build-emacs-elisp-ffi-git-2014-11-03.drv-0/elisp-ffi-git89PeO/elisp-ffi-git-2014-11-03/ffi.el
Built in 0.018s, finished at Thu Nov 12 19:25:03 2015
installing
Parsing tar file...
Parsing tar file...done
Parsing tar file...
Parsing tar file...done
Package does not untar cleanly into directory elisp-ffi-git-2014snapshot11snapshot3/
builder for ‘/nix/store/1idhfzwwm2pgi88mq7i8v3c5saham865-emacs-elisp-ffi-git-2014-11-03.drv’ failed with exit code 255
error: build of ‘/nix/store/1idhfzwwm2pgi88mq7i8v3c5saham865-emacs-elisp-ffi-git-2014-11-03.drv’ failed
```

Here is my non working patch:

``` patch
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index d36100a..ca6f67e 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -33,7 +33,7 @@

 { overrides

-, lib, stdenv, fetchurl, fetchgit, fetchFromGitHub, fetchhg
+, pkgs, lib, stdenv, fetchurl, fetchgit, fetchFromGitHub, fetchhg

 , emacs
 , trivialBuild
@@ -99,6 +99,29 @@ let self = _self // overrides;
     };
   };

+  elisp-ffi = melpaBuild rec {
+    pname = "elisp-ffi-git";
+    version = "2014-11-03";
+    src = fetchFromGitHub {
+        owner = "skeeto";
+        repo = "elisp-ffi";
+        rev = "eb3d826d68ace9f9a41515ab3820376c0d141634";
+        sha256 = "0w7r56qf2h8wgfs81fc9k8w8949kf2djyhsh8p12dk365nm11n2s";
+    };
+    buildInputs = [ pkgs.libffi ];
+    preBuild = "make";
+    meta = {
+      description = "Emacs Lisp Foreign Function Interface";
+      longDescription = ''
+      This library provides an FFI for Emacs Lisp so that Emacs
+      programs can invoke functions in native libraries. It works by
+      driving a subprocess to do the heavy lifting, passing result
+      values on to Emacs.
+      '';
+      license = publicDomain;
+    };
+  };
+
   agda2-mode = with external; trivialBuild {
     pname = "agda-mode";
     version = Agda.version;
~/nixpkgs $ 
```
