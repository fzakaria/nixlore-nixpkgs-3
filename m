From: "Patrick John Wheeler" <Patrick.John.Wheeler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Addded for ./doc, ./lib files, added (pre|post)Install support.
Date: Mon, 15 Apr 2013 21:21:46 +0000
Message-ID: <466.patch.b2c3dc571e11@nixpkgs.nixlore.dev>
In-Reply-To: <466@nixpkgs.nixlore.dev>
References: <466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466/commits/b2c3dc571e11d1fc07206c7e301648318fcf54d4
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this commit ghc-wrappers will add ghc's documentation to
./nix-profile. ${ghc.version} is appended to the default documenation
fold so multiple ghc versions will not clobber each other.

Added support for preInstall and postInstall hooks.
---
 pkgs/development/compilers/ghc/wrapper.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/compilers/ghc/wrapper.nix b/pkgs/development/compilers/ghc/wrapper.nix
index bc28fdc91319..eb4df0eb363a 100644
--- a/pkgs/development/compilers/ghc/wrapper.nix
+++ b/pkgs/development/compilers/ghc/wrapper.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation ({
 
   unpackPhase = "true";
   installPhase = ''
+    eval "$preInstall"
+
     mkdir -p $out/bin
     cp $GHCGetPackages $out/bin/ghc-get-packages.sh
     chmod 755 $out/bin/ghc-get-packages.sh
@@ -47,6 +49,20 @@ stdenv.mkDerivation ({
     chmod +x $out/bin/ghc-packages
     mkdir -p $out/nix-support
     ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
+
+    eval "$postInstall"
+  '';
+
+  #  copy ./share and ./lib from ghc to ghc-wrapper.  Without this the 
+  # documentation and lib folders will be missing.
+  postFixup= ''
+    # make sure doc file exists, only needed when this is the first package
+    # insstalled that needs a doc folder.
+    mkdir -p $out/share/doc
+    cp -r $ghc/lib $out/lib
+
+    # copy ./doc/ghc to ./doc/ghc-${ghc.version} to prevent name conflicts
+    cp -r $ghc/share/doc/ghc $out/share/doc/ghc-${ghc.version}
   '';
 
   GHCGetPackages = ./ghc-get-packages.sh;
