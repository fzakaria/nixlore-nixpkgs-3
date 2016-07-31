From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] kdeEnv: use package version, not ecm version
Date: Sun, 31 Jul 2016 14:49:49 +0000
Message-ID: <17402.patch.22bc6f01cfaa@nixpkgs.nixlore.dev>
In-Reply-To: <17402@nixpkgs.nixlore.dev>
References: <17402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17402/commits/22bc6f01cfaa86953802060138128a2783781b4d
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/default.nix |  1 -
 pkgs/development/libraries/kde-frameworks/kde-env.nix | 11 ++++-------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index 5962c16860db..bf27d52dceb5 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -56,7 +56,6 @@ let
     kdeEnv = import ./kde-env.nix {
       inherit (pkgs) stdenv lib;
       inherit (pkgs.xorg) lndir;
-      inherit ecmNoHooks;
     };
 
     kdeWrapper = import ./kde-wrapper.nix {
diff --git a/pkgs/development/libraries/kde-frameworks/kde-env.nix b/pkgs/development/libraries/kde-frameworks/kde-env.nix
index f4ad528454b2..c77ff49bfeaf 100644
--- a/pkgs/development/libraries/kde-frameworks/kde-env.nix
+++ b/pkgs/development/libraries/kde-frameworks/kde-env.nix
@@ -1,14 +1,11 @@
-{ stdenv, lib, lndir, ecmNoHooks }:
+{ stdenv, lib, lndir }:
 
-name: pkgs:
+drv: pkgs:
 
-let
-  inherit (builtins.parseDrvName ecmNoHooks.name) version;
-in
 stdenv.mkDerivation {
-  name = "kde-env-${name}";
+  name = "kde-env-${drv.name}";
   nativeBuildInputs = [ lndir ];
-  propagatedUserEnvPkgs = builtins.map lib.getBin pkgs;
+  propagatedUserEnvPkgs = builtins.map lib.getBin ([drv] ++ pkgs);
   unpackPhase = "true";
   configurePhase = "runHook preConfigure; runHook postConfigure";
   buildPhase = "true";
