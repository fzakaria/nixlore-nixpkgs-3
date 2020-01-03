From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] next: Fix #74258
Date: Fri, 03 Jan 2020 10:34:28 +0000
Message-ID: <74265.c570533988@nixpkgs.nixlore.dev>
In-Reply-To: <74265@nixpkgs.nixlore.dev>
References: <74265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74265#issuecomment-570533988
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried

```patch
diff --git a/pkgs/applications/networking/browsers/next/default.nix b/pkgs/applications/networking/browsers/next/default.nix
index 97c65fc12ef..6cc5316c098 100644
--- a/pkgs/applications/networking/browsers/next/default.nix
+++ b/pkgs/applications/networking/browsers/next/default.nix
@@ -3,6 +3,8 @@
 , lispPackages
 , sbcl
 , callPackage
+, libfixposix
+, xclip
 }:
 
 let
@@ -59,6 +61,7 @@ stdenv.mkDerivation rec {
     trivia
     trivial-clipboard
     unix-opts
+    quicklisp
   ];
 
   prePatch = ''
@@ -66,16 +69,23 @@ stdenv.mkDerivation rec {
       --replace "next-gtk-webkit" "${next-gtk-webkit}/bin/next-gtk-webkit"
   '';
 
-  buildPhase = ''
-    common-lisp.sh --eval "(require :asdf)" \
-                   --eval "(asdf:load-asd (truename \"next.asd\") :name \"next\")" \
-                   --eval '(asdf:make :next)' \
-                   --quit
+  preConfigure = ''
+    export HOME=$TMPDIR
   '';
 
-  installPhase = ''
-    install -D -m0755 next $out/bin/next
-  '';
+  makeFlags = [
+    "PREFIX=${placeholder ''out''}"
+    "NEXT_INTERNAL_QUICKLISP=false"
+  ];
+
+  buildFlags = [
+    "next"
+  ];
+
+  installTargets = [
+    "install-next"
+    "install-assets"
+  ];
 
   # Stripping destroys the generated SBCL image
   dontStrip = true;
```

to see if it fixes https://github.com/NixOS/nixpkgs/pull/76838 but it failed with

```
  Package QL does not exist.
```
