From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml: enable structuredAttrs
Date: Wed, 16 Dec 2026 16:24:26 +0000
Message-ID: <603257.patch.874c0e20de2f@nixpkgs.nixlore.dev>
In-Reply-To: <603257@nixpkgs.nixlore.dev>
References: <603257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603257/commits/874c0e20de2f99e1ea904727fffa7b2ec7cbb7b2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/generic.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index ccb158f74fea..9bd7df053a96 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -124,8 +124,10 @@ stdenv.mkDerivation (
       ]
       ++ optional (stdenv.hostPlatform.isStatic && (lib.versionOlder version "4.08")) "-no-shared-libs"
       ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform && lib.versionOlder version "4.08") [
-        "-host ${stdenv.hostPlatform.config}"
-        "-target ${stdenv.targetPlatform.config}"
+        "-host"
+        stdenv.hostPlatform.config
+        "-target"
+        stdenv.targetPlatform.config
       ]
       ++ optional noNakedPointers (flags "--disable-naked-pointers" "-no-naked-pointers")
       ++ optional finalArgs.doCheck "--enable-ocamltest";
@@ -195,7 +197,7 @@ stdenv.mkDerivation (
         AS="${stdenv.cc}/bin/cc -c" ASPP="${stdenv.cc}/bin/cc -c"
       ''
       + optionalString (lib.versionOlder version "4.08" && stdenv.hostPlatform.isStatic) ''
-        configureFlagsArray+=("-cc" "$CC" "-as" "$AS" "-partialld" "$LD -r")
+        configureFlags+=("-cc" "$CC" "-as" "$AS" "-partialld" "$LD -r")
       '';
     postBuild = ''
       mkdir -p $out/include
@@ -209,6 +211,8 @@ stdenv.mkDerivation (
     checkTarget = "tests";
     inherit doCheck;
 
+    __structuredAttrs = true;
+
     meta = {
       homepage = "https://ocaml.org/";
       branch = versionNoPatch;
