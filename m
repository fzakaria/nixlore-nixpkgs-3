From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosody: 13.0.8 -> 13.0.9
Date: Mon, 21 Dec 2026 23:13:56 +0000
Message-ID: <605758.patch.ef073c0c3bf5@nixpkgs.nixlore.dev>
In-Reply-To: <605758@nixpkgs.nixlore.dev>
References: <605758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605758/commits/ef073c0c3bf5d07dc4117c6fa8c43a4b3bf27adc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release announcement: https://blog.prosody.im/prosody-13.0.9-released/

(cherry picked from commit 5136cbc21f53ef4715ce5e8c392626720d51d628)
---
 pkgs/by-name/pr/prosody/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prosody/package.nix b/pkgs/by-name/pr/prosody/package.nix
index 4492fe17148a..2b30c9bc3921 100644
--- a/pkgs/by-name/pr/prosody/package.nix
+++ b/pkgs/by-name/pr/prosody/package.nix
@@ -38,11 +38,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prosody";
-  version = "13.0.8"; # also update communityModules
+  version = "13.0.9"; # also update communityModules
 
   src = fetchurl {
     url = "https://prosody.im/downloads/source/prosody-${finalAttrs.version}.tar.gz";
-    hash = "sha256-FNjac2njjQ7vNJFf9ECZu4QuukzFuTHK54LgL+ucYiY=";
+    hash = "sha256-Pde6b1EcqtgH7hRnQXvoNTVvXAg1mgsoNfclzNV4ZMA=";
   };
 
   # A note to all those merging automated updates: Please also update this
@@ -50,8 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   # version.
   communityModules = fetchhg {
     url = "https://hg.prosody.im/prosody-modules";
-    rev = "e9ec93949fe0";
-    hash = "sha256-r3q8c4D8WFyor/nml+apk1pWxJuxQX9XJZ3CqLHSReE=";
+    rev = "ab902813457c";
+    hash = "sha256-6mzr4XSC7UeRQ/jtyTKcK9kmaY2nxHLBhM6Tpb2Tl6o=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
