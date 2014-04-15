From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] Add useFakeTime for python, groff, kernel.
Date: Tue, 15 Apr 2014 14:02:28 +0000
Message-ID: <2281.patch.139262e80291@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/139262e8029153794cd4fc75aaad965badd3af61
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/2.7/default.nix | 2 +-
 pkgs/os-specific/linux/kernel/generic.nix            | 1 +
 pkgs/tools/text/groff/default.nix                    | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index 05fb8134f854..8e01ec994f04 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -73,7 +73,7 @@ let
 
     NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin "-msse2";
     DETERMINISTIC_BUILD = 1;
-
+    useFakeTime = 1;
     setupHook = ./setup-hook.sh;
 
     postInstall =
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 13250e45494f..800af8355e30 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -57,6 +57,7 @@ let
     autoModules = stdenv.platform.kernelAutoModules;
     arch = stdenv.platform.kernelArch;
 
+    useFakeTime = 1;
     crossAttrs = let
         cp = stdenv.cross.platform;
       in {
diff --git a/pkgs/tools/text/groff/default.nix b/pkgs/tools/text/groff/default.nix
index cd1d719bdaf5..99c191fdc3ae 100644
--- a/pkgs/tools/text/groff/default.nix
+++ b/pkgs/tools/text/groff/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     '';
   };
 
+  useFakeTime = 1;
   postInstall = ''
       # Remove example output with (random?) colors to 
       # avoid non-determinism in the output
