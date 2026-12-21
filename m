From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] zbar: modernize
Date: Mon, 21 Dec 2026 07:47:49 +0000
Message-ID: <605373.patch.2bc8cad155f2@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/2bc8cad155f260d269c703bf65c2b6eba60a6463
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zb/zbar/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zb/zbar/package.nix b/pkgs/by-name/zb/zbar/package.nix
index cd879801723c..61810c1d9c7a 100644
--- a/pkgs/by-name/zb/zbar/package.nix
+++ b/pkgs/by-name/zb/zbar/package.nix
@@ -28,10 +28,13 @@
   argp-standalone,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zbar";
   version = "0.23.93";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "lib"
@@ -43,8 +46,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "mchehab";
     repo = "zbar";
-    rev = version;
-    sha256 = "sha256-6gOqMsmlYy6TK+iYPIBsCPAk8tYDliZYMYeTOidl4XQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-6gOqMsmlYy6TK+iYPIBsCPAk8tYDliZYMYeTOidl4XQ=";
   };
 
   patches = [
@@ -176,8 +179,8 @@ stdenv.mkDerivation rec {
     '';
     maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.unix;
-    license = lib.licenses.lgpl21;
+    license = lib.licenses.lgpl21Plus;
     homepage = "https://github.com/mchehab/zbar";
     mainProgram = "zbarimg";
   };
-}
+})
