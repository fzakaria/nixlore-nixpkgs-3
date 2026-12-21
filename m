From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] slang: modernize
Date: Mon, 21 Dec 2026 08:33:03 +0000
Message-ID: <605385.patch.95f227eebc13@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/95f227eebc131304d56e8201f8f8fd85ba859656
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sl/slang/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sl/slang/package.nix b/pkgs/by-name/sl/slang/package.nix
index 5260e5bf36d7..a1a7edf8ffc6 100644
--- a/pkgs/by-name/sl/slang/package.nix
+++ b/pkgs/by-name/sl/slang/package.nix
@@ -10,13 +10,16 @@
   writeScript,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "slang";
   version = "2.3.3";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://www.jedsoft.org/releases/slang/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-+RRQVK4TGXPGEgjqgkhtXdEOPFza0jt8SgYXdDyPWhg=";
+    url = "https://www.jedsoft.org/releases/slang/slang-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-+RRQVK4TGXPGEgjqgkhtXdEOPFza0jt8SgYXdDyPWhg=";
   };
 
   outputs = [
@@ -74,7 +77,7 @@ stdenv.mkDerivation rec {
       # Expect the text in format of 'Version 2.3.3</td>'
       new_version="$(curl -s https://www.jedsoft.org/slang/ |
           pcre2grep -o1 'Version ([0-9.]+)</td>')"
-      update-source-version ${pname} "$new_version"
+      update-source-version ${finalAttrs.pname} "$new_version"
     '';
   };
 
@@ -106,4 +109,4 @@ stdenv.mkDerivation rec {
     mainProgram = "slsh";
     platforms = lib.platforms.unix;
   };
-}
+})
