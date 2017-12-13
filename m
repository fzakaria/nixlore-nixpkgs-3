From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Additional aborts -> throws on platform checks
Date: Wed, 13 Dec 2017 00:32:48 +0000
Message-ID: <32620.patch.0bc2abbf9b68@nixpkgs.nixlore.dev>
In-Reply-To: <32620@nixpkgs.nixlore.dev>
References: <32620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32620/commits/0bc2abbf9b68739f39de3e2ecde7efe88b138b00
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/vm/build-vm.nix | 2 +-
 pkgs/games/steam/runtime.nix           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
index 7e80acb97c47..e3e85c23d3e1 100644
--- a/pkgs/development/pharo/vm/build-vm.nix
+++ b/pkgs/development/pharo/vm/build-vm.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     else if stdenv.isLinux && stdenv.isx86_64  then "linux64x64"
     else if stdenv.isDarwin && stdenv.isi686   then "macos32x86"
     else if stdenv.isDarwin && stdenv.isx86_64 then "macos64x64"
-    else abort "Unsupported platform: only Linux/Darwin x86/x64 are supported.";
+    else throw "Unsupported platform: only Linux/Darwin x86/x64 are supported.";
 
   # Shared data (for the sources file)
   pharo-share = import ./share.nix { inherit stdenv fetchurl unzip; };
diff --git a/pkgs/games/steam/runtime.nix b/pkgs/games/steam/runtime.nix
index fa1da4791963..6a7696bb2338 100644
--- a/pkgs/games/steam/runtime.nix
+++ b/pkgs/games/steam/runtime.nix
@@ -2,7 +2,7 @@
 
 let arch = if stdenv.system == "x86_64-linux" then "amd64"
            else if stdenv.system == "i686-linux" then "i386"
-           else abort "Unsupported platform";
+           else throw "Unsupported platform";
 
     input = builtins.getAttr arch (import ./runtime-generated.nix { inherit fetchurl; });
 
