From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcanist: 0-unstable-2026-07-19 -> 2026.27-unstable-2026-12-15
Date: Tue, 15 Dec 2026 18:53:23 +0000
Message-ID: <602905.patch.e06e09bc79ac@nixpkgs.nixlore.dev>
In-Reply-To: <602905@nixpkgs.nixlore.dev>
References: <602905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602905/commits/e06e09bc79acba20579c61dc9f329680e523b2b6
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcanist/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
index d3bd78363c3b..71bd7633ca4c 100644
--- a/pkgs/by-name/ar/arcanist/package.nix
+++ b/pkgs/by-name/ar/arcanist/package.nix
@@ -9,6 +9,7 @@
   installShellFiles,
   which,
   python3,
+  nix-update-script,
 }:
 
 # Make a custom wrapper. If `wrapProgram` is used, arcanist thinks .arc-wrapped is being
@@ -28,15 +29,15 @@ let
 in
 stdenv.mkDerivation {
   pname = "arcanist";
-  version = "0-unstable-2026-07-19";
+  version = "2026.27-unstable-2026-12-15";
 
   # The phorgeit fork is the maintained continuation of the upstream
   # (archived) phacility/arcanist.
   src = fetchFromGitHub {
     owner = "phorgeit";
     repo = "arcanist";
-    rev = "b084cd508f587aaa2ed6fef5e2cee163b4bdd259";
-    hash = "sha256-8QxRCYF4gnuuOBO2lZm9bbfj0ApeqUobPy/MXfhH8zE=";
+    rev = "451ec01daa8dc4b87fc9c9256fa926cd77f73c0b";
+    hash = "sha256-oW8aSjpkI3ZxYqyf0wePfO2JjDg9hYugrHAISE/4ZE0=";
   };
 
   patches = [
@@ -57,11 +58,6 @@ stdenv.mkDerivation {
     php
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
-    substituteInPlace support/xhpast/Makefile \
-      --replace-fail "-minline-all-stringops" ""
-  '';
-
   makeFlags = [
     "-C"
     "support/xhpast"
@@ -98,6 +94,8 @@ stdenv.mkDerivation {
     $out/bin/phage help alias -- > /dev/null
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Command line interface to Phorge and Phabricator";
     homepage = "https://we.phorge.it/";
