From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update documentation to explain when callStack2nix cannot be used.
Date: Tue, 07 May 2019 02:20:53 +0000
Message-ID: <61067.patch.2c40da741630@nixpkgs.nixlore.dev>
In-Reply-To: <61067@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067/commits/2c40da741630e051591d8800d16874ad0b6f78ee
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/make-package-set.nix      | 37 +++++++++++++++++--
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index c867397760ae..a3533e948664 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -360,10 +360,39 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
     # environment.  However, callStack2nix should not be used if you want to
     # hack on the PureScript compiler itself.
     #
-    # TODO: Currently this doesn't work for stack.yaml files that have extra-deps
-    # that come from places other than Hackage.  This is due to an unfortunate
-    # interaction between stack2nix and cabal2nix.  In theory, this should be able
-    # to be fixed.
+    # WARNING: Currently this doesn't work for stack.yaml files that have
+    # extra-deps that are specified as git repos, HTTP(S) URLs, etc.
+    #
+    # An example non-working stack.yaml file would look like the following:
+    #
+    #   resolver: lts-13.17
+    #   packages:
+    #     - .
+    #   extra-deps:
+    #     - git: 'https://github.com/ekmett/lens.git'
+    #       commit: '867f1ff48d2576b4d7cf50d1f971ce5496650a47'
+    #     - http://hackage.haskell.org/package/conduit-1.3.1.1/conduit-1.3.1.1.tar.gz
+    #
+    # This stack.yaml will not work with callStack2nix because the lens and
+    # conduit extra-deps are specified as a git repo and HTTP URL.
+    #
+    # The following is a similar stack.yaml file that will work with
+    # callStack2nix:
+    #
+    #   resolver: lts-13.17
+    #   packages:
+    #     - .
+    #   extra-deps:
+    #     - lens-4.17.1
+    #     - conduit-1.3.1.1
+    #
+    # This stack.yaml will work, because all the extra-deps are specified as
+    # packages on Hackage.
+    #
+    # This is due to an unfortunate interaction between stack2nix and
+    # cabal2nix.  See
+    # https://github.com/NixOS/nixpkgs/pull/61067#discussion_r282447134
+    # for the technical details.
     callStack2nix =
       { # The source for the Haskell package that contains a stack.yaml file.
         src
