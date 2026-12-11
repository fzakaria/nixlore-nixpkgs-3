From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia_113: 1.13.4 -> 1.13.6
Date: Fri, 11 Dec 2026 12:21:08 +0000
Message-ID: <600766.patch.d30461fc926c@nixpkgs.nixlore.dev>
In-Reply-To: <600766@nixpkgs.nixlore.dev>
References: <600766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600766/commits/d30461fc926cc11992eb840ad1f474fd3b75e029
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add pkg-config to nativeBuildInputs for 1.13+, required by bundled nghttp2 1.72.0
---
 pkgs/development/compilers/julia/default.nix | 4 ++--
 pkgs/development/compilers/julia/generic.nix | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 3adf47bd6c14..c27e0b275446 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -157,8 +157,8 @@ in
   julia_113 = wrapJulia (
     callPackage
       (import ./generic.nix {
-        version = "1.13.4";
-        hash = "sha256-VbtEQsiHo+mfKHtTxGf91eeON2NE6iqEhldC0Ton1xw=";
+        version = "1.13.6";
+        hash = "sha256-GeP1hPD09cNb0a8Ncs++azKgFane9YLXd+DuE3mtM6c=";
         patches = [
           # Upstream only sets CMAKE_BUILD_RPATH on Darwin (JuliaLang/julia#63103).
           # On Linux in the Nix sandbox, intermediate build tools like llvm-min-tblgen
diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 1ce1a561f986..d232270ffa68 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -18,6 +18,7 @@
   perl,
   gnum4,
   openssl,
+  pkg-config,
   libxml2,
   zlib,
   buildPackages,
@@ -84,6 +85,9 @@ stdenv.mkDerivation rec {
     gnum4
     openssl
   ]
+  ++ lib.optionals (lib.versionAtLeast version "1.13") [
+    pkg-config
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     curl
     darwin.DarwinTools
