From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] rocqPackages.MenhirLib: enable for Rocq 9.3
Date: Mon, 21 Dec 2026 21:33:53 +0000
Message-ID: <605724.patch.5b847f221bd8@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/5b847f221bd803eabe47766c03f5d661fb96915b
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex:gpt-6.2-sol
---
 .../development/rocq-modules/MenhirLib/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/MenhirLib/default.nix b/pkgs/development/rocq-modules/MenhirLib/default.nix
index 6433b7813f45..b8fd46874f84 100644
--- a/pkgs/development/rocq-modules/MenhirLib/default.nix
+++ b/pkgs/development/rocq-modules/MenhirLib/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   mkCoqDerivation,
+  fetchpatch,
   coq,
   stdlib,
   version ? null,
@@ -18,7 +19,7 @@ let
       in
       with lib.versions;
       lib.switch coq.coq-version [
-        (case (range "8.12" "9.2") "20260203")
+        (case (range "8.12" "9.3") "20260203")
         (case (range "8.7" "8.11") "20200624")
       ] null;
     release = {
@@ -47,5 +48,14 @@ MenhirLib.overrideAttrs (
   if oldAttrs.version <= "20211230" then
     { installPhase = "make TARGET=$out/lib/coq/${coq.coq-version}/user-contrib/MenhirLib install"; }
   else
-    { }
+    lib.optionalAttrs (coq.coq-version == "9.3" && oldAttrs.version == "20260203") {
+      patches = (oldAttrs.patches or [ ]) ++ [
+        # Rocq 9.3 requires Proof to precede tactics.
+        (fetchpatch {
+          name = "menhirlib-rocq-9.3.patch";
+          url = "https://gitlab.inria.fr/fpottier/menhir/-/commit/6dedce5de5df8f139c42326f3bd95e7a1c878674.patch";
+          hash = "sha256-S0IwSS91RfkaLDKjVtNjLg+KCpm8cbex6UbE6pkLwKw=";
+        })
+      ];
+    }
 )
