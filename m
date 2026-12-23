From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yeswiki: Modernize
Date: Wed, 23 Dec 2026 17:28:37 +0000
Message-ID: <606549.patch.1712561cd8b7@nixpkgs.nixlore.dev>
In-Reply-To: <606549@nixpkgs.nixlore.dev>
References: <606549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606549/commits/1712561cd8b7f86617b387c3f75d69dea0fb9580
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223172837.VX8LLmhMeT2vuDkuh3iUsfY5E6_sZ4aAbC7F3CkIc9c@z>

---
 pkgs/by-name/ye/yeswiki/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
index 75be82b83239..813917440606 100644
--- a/pkgs/by-name/ye/yeswiki/package.nix
+++ b/pkgs/by-name/ye/yeswiki/package.nix
@@ -4,16 +4,14 @@
   fetchurl,
   unzip,
 }:
-let
-  version = "4.6.7";
-in
-stdenv.mkDerivation {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "yeswiki";
-  inherit version;
+  version = "4.6.7";
 
   # The release archive contains the bundled PHP and JavaScript dependencies.
   src = fetchurl {
-    url = "https://github.com/YesWiki/yeswiki/releases/download/v${version}/yeswiki-v${version}.zip";
+    url = "https://github.com/YesWiki/yeswiki/releases/download/v${finalAttrs.version}/yeswiki-v${finalAttrs.version}.zip";
     hash = "sha256-QgF08amdCh4q3E3/wat4e/KhIWMtBTkFJzT3p5m61FU=";
   };
 
@@ -35,4 +33,4 @@ stdenv.mkDerivation {
     license = lib.licenses.agpl3Only;
     maintainers = [];
   };
-}
+})
