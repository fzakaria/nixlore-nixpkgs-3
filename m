From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/71] ocamlPackages.lablgl: enable structuredAttrs, use finalAttrs
Date: Tue, 22 Dec 2026 14:04:30 +0000
Message-ID: <605990.patch.65e2b50b8667@nixpkgs.nixlore.dev>
In-Reply-To: <605990@nixpkgs.nixlore.dev>
References: <605990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605990/commits/65e2b50b86674e183429402e6bad34cc5c4d9f1a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222140430.pAQ-_TBmDZkzrDkyPLWwnOvstYga9tUHudAzQbqaPww@z>

---
 pkgs/development/ocaml-modules/lablgl/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lablgl/default.nix b/pkgs/development/ocaml-modules/lablgl/default.nix
index 45ea0db2dc0c..8eb72fcd625a 100644
--- a/pkgs/development/ocaml-modules/lablgl/default.nix
+++ b/pkgs/development/ocaml-modules/lablgl/default.nix
@@ -9,14 +9,14 @@
   camlp-streams,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-lablgl";
   version = "1.07";
 
   src = fetchFromGitHub {
     owner = "garrigue";
     repo = "lablgl";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-GiQKHMn5zHyvDrA2ve12X5YTm3/RZp8tukIqifgVaW4=";
   };
 
@@ -64,6 +64,8 @@ stdenv.mkDerivation rec {
     cp ./META $out/lib/ocaml/${ocaml.version}/site-lib/lablgl
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "OpenGL bindings for ocaml";
     homepage = "http://wwwfun.kurims.kyoto-u.ac.jp/soft/lsl/lablgl.html";
@@ -75,4 +77,4 @@ stdenv.mkDerivation rec {
     mainProgram = "lablglut";
     broken = lib.versionOlder ocaml.version "4.06";
   };
-}
+})
