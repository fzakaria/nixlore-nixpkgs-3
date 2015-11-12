From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisp-ffi: init at git 2014-11-03
Date: Thu, 12 Nov 2015 21:43:51 +0000
Message-ID: <10984.c156245412@nixpkgs.nixlore.dev>
In-Reply-To: <10984@nixpkgs.nixlore.dev>
References: <10984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10984#issuecomment-156245412
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is with `version` field, melpaBuild doesn't like it.
Also `-git` in the name is not nice.

This seems to work (you might want to change "ffi.el" to "*.el" in
`files`, I'm not sure whenever `ffi-test.el` is actually needed):

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16ef3b0..bf15aa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11495,7 +11495,7 @@ let
     external = {
       inherit (haskellPackages) ghc-mod structured-haskell-mode Agda;
       inherit (pythonPackages) elpy;
-      inherit rtags;
-      inherit rtags libffi;
   };
  };

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 7fcc5c6..c03898d 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -458,6 +458,30 @@ let self = _self // overrides;
     };
   };
-  elisp-ffi = melpaBuild rec {
-    pname = "elisp-ffi";
-    version = "20141103";
-    src = fetchFromGitHub {
-        owner = "skeeto";
-        repo = "elisp-ffi";
-        rev = "eb3d826d68ace9f9a41515ab3820376c0d141634";
-        sha256 = "0w7r56qf2h8wgfs81fc9k8w8949kf2djyhsh8p12dk365nm11n2s";
-    };
-    buildInputs = [ external.libffi ];
-    preBuild = "make";
-    files = [ "ffi-glue" "ffi.el" ];
-    meta = {
-      description = "Emacs Lisp Foreign Function Interface";
-      longDescription = ''
-      This library provides an FFI for Emacs Lisp so that Emacs
-      programs can invoke functions in native libraries. It works by
-      driving a subprocess to do the heavy lifting, passing result
-      values on to Emacs.
-      '';
-      license = publicDomain;
-    };
-  };
  +
  elpy = melpaBuild rec {
   pname   = "elpy";
   version = external.elpy.version;
