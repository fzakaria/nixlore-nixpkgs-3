From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jcal: 0.5.1 -> 0.6.0
Date: Mon, 07 Dec 2026 21:50:38 +0000
Message-ID: <598956.patch.860104992362@nixpkgs.nixlore.dev>
In-Reply-To: <598956@nixpkgs.nixlore.dev>
References: <598956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598956/commits/860104992362b6450303565ff70fe55c84836dd1
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/jc/jcal/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/jc/jcal/package.nix b/pkgs/by-name/jc/jcal/package.nix
index c4ee36d6a4b9..d5753f2efe34 100644
--- a/pkgs/by-name/jc/jcal/package.nix
+++ b/pkgs/by-name/jc/jcal/package.nix
@@ -1,31 +1,31 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
+  fetchurl,
   readline,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jcal";
-  version = "0.5.1";
+  version = "0.6.0";
 
-  src = fetchFromGitHub {
-    owner = "persiancal";
-    repo = "jcal";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-vJc5uijZlvohEtiS03LYlqtswVE38S9/ejlHrmZ0wqA=";
+  src = fetchurl {
+    url = "https://download.savannah.nongnu.org/releases/jcal/jcal-${finalAttrs.version}.tar.gz";
+    hash = "sha256-H/MLVcKqqEg84TZ0we0IxKbMoxvKpZi9I4icF9uypBk=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ readline ];
 
-  preAutoreconf = "cd sources/";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-V";
 
   meta = {
     description = "Jalali calendar is a small and portable free software library to manipulate date and time in Jalali calendar system";
     homepage = "http://nongnu.org/jcal/";
     license = lib.licenses.gpl3;
+    mainProgram = "jcal";
     maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.all;
   };
