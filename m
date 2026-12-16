From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-signal: 26.11 -> 26.12
Date: Wed, 16 Dec 2026 18:17:01 +0000
Message-ID: <603320.patch.31f0ea5b6515@nixpkgs.nixlore.dev>
In-Reply-To: <603320@nixpkgs.nixlore.dev>
References: <603320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603320/commits/31f0ea5b65154d3380cf94582236a870cd70f587
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0d6c154eef042631de30c0dfd257442dcc872b6)
---
 pkgs/by-name/ma/mautrix-signal/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index c7620fa88159..9bf8586aeb25 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -20,14 +20,14 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "mautrix-signal";
-  version = "26.11";
-  tag = "v0.2611.0";
+  version = "26.12";
+  tag = "v0.2612.0";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "signal";
     inherit (finalAttrs) tag;
-    hash = "sha256-/Jr2cRjccNPmIXQQdI2Mt1izeSxTLkSTldSW/5W/9yo=";
+    hash = "sha256-aJYdf83/r3vX4Nmc5U6LfeZtggXzq0ohBhLOkQDTVnc=";
   };
 
   buildInputs =
@@ -40,13 +40,13 @@ buildGoModule (finalAttrs: {
       zlib
     ];
 
-  tags = lib.optional withGoolm "goolm";
+  tags = lib.optional (!withGoolm) "libolm";
 
   env = lib.optionalAttrs withGoolm {
     CGO_LDFLAGS = toString [ cppStdLib ];
   };
 
-  vendorHash = "sha256-16OVFkboYzZM3RORAuskvCBRAA3lx1MFXNIddSqsuVY=";
+  vendorHash = "sha256-/mpB28RxsxtQqOB+5PlPV4/6QLLVdIGaTIows5RL2OM=";
 
   ldflags = [
     "-X"
