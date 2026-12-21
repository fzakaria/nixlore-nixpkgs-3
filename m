From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] usbredir: modernize
Date: Mon, 21 Dec 2026 08:33:02 +0000
Message-ID: <605385.patch.ef80504f8f0e@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/ef80504f8f0ea02a5b78809fb4277355ce78f0a4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/us/usbredir/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/us/usbredir/package.nix b/pkgs/by-name/us/usbredir/package.nix
index 714fd438fd65..6168a206a30c 100644
--- a/pkgs/by-name/us/usbredir/package.nix
+++ b/pkgs/by-name/us/usbredir/package.nix
@@ -9,15 +9,18 @@
   libusb1,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "usbredir";
   version = "0.15.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "spice";
     repo = "usbredir";
-    rev = "${pname}-${version}";
+    tag = "usbredir-${finalAttrs.version}";
     hash = "sha256-a+RaJO70jxsrVwSG+PzDg2luvBHqBdNdRdLOGhdhjzY=";
   };
 
@@ -36,9 +39,9 @@ stdenv.mkDerivation rec {
   ];
 
   mesonFlags = [
-    "-Dgit_werror=disabled"
-    "-Dtools=enabled"
-    "-Dfuzzing=disabled"
+    (lib.mesonEnable "git_werror" false)
+    (lib.mesonEnable "tools" true)
+    (lib.mesonEnable "fuzzing" false)
   ];
 
   outputs = [
@@ -54,4 +57,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     teams = [ lib.teams.freedesktop ];
   };
-}
+})
