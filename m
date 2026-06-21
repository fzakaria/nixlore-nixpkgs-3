From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv.mkDerivation: use checkedDerivation
Date: Sun, 21 Jun 2026 00:00:58 +0000
Message-ID: <533770.patch.0f226d4cd826@nixpkgs.nixlore.dev>
In-Reply-To: <533770@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770/commits/0f226d4cd82633a58658250091aaf8ddb902d50b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 73f980fd018a..d322957389f1 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -12,12 +12,12 @@ let
   inherit (lib)
     any
     attrNames
+    checkedDerivation
     concatLists
     concatMap
     concatMapStringsSep
     concatStringsSep
     elem
-    extendDerivation
     filter
     filterAttrs
     foldl'
@@ -983,7 +983,7 @@ let
         ) env';
     in
 
-    extendDerivation validity.handled (
+    checkedDerivation validity.handled (
       {
         # A derivation that always builds successfully and whose runtime
         # dependencies are the original derivations build time dependencies
@@ -1039,7 +1039,7 @@ let
         # should be made available to Nix expressions using the
         # derivation (e.g., in assertions).
         passthru
-    ) (derivation (derivationArg // checkedEnv));
+    ) (derivationArg // checkedEnv);
 
 in
 {
