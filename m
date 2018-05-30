From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] WIP
Date: Wed, 30 May 2018 17:07:41 +0000
Message-ID: <41264.patch.c9a352b08af2@nixpkgs.nixlore.dev>
In-Reply-To: <41264@nixpkgs.nixlore.dev>
References: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264/commits/c9a352b08af2ad1ce43b567207b1ff2ecade3cab
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/networking/ns3/default.nix            | 3 ++-
 pkgs/top-level/all-packages.nix                             | 6 ++++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
index 9de44f989e00..4ef5e5556f63 100644
--- a/pkgs/development/libraries/science/networking/ns3/default.nix
+++ b/pkgs/development/libraries/science/networking/ns3/default.nix
@@ -21,7 +21,8 @@
 , dia, tetex ? null, ghostscript ? null, texlive ? null
 
 # generates python bindings
-, pythonSupport ? false, ncurses ? null
+# TODO turn false afterwards
+, pythonSupport ? true, ncurses ? null
 
 # All modules can be enabled by choosing 'all_modules'.
 # we include here the DCE mandatory ones
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c44d43c3d8e..4796615c9525 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21719,10 +21719,12 @@ with pkgs;
 
   megam = callPackage ../applications/science/misc/megam { };
 
-  ns-3 = callPackage ../development/libraries/science/networking/ns3 {
+  ns-3 = callPackage ../development/libraries/science/networking/ns3 { };
+
+  ns3clang = ns-3.override {
     # can't find pyembed with it
     # stdenv = llvmPackages.libcxxStdenv; # fails
-    # stdenv = clangStdenv;
+    stdenv = clangStdenv;
   };
 
   root = callPackage ../applications/science/misc/root {
