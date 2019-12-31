From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] fixup! stdenv.mkDerivation: add support for env attrset
Date: Tue, 31 Dec 2019 07:30:01 +0000
Message-ID: <76732.patch.7ed6a4470558@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732/commits/7ed6a4470558ce1eda359cb34fcdfa289e5b29dd
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 87f8e54a601b..283693d3b4d4 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -182,6 +182,8 @@ in rec {
         lib.unique (lib.concatMap (input: input.__propagatedImpureHostDeps or [])
           (lib.concatLists propagatedDependencies));
 
+      envIsExportable = lib.isAttrs env && !lib.isDerivation env;
+
       derivationArg =
         (removeAttrs attrs
           (["meta" "passthru" "pos"
@@ -189,7 +191,7 @@ in rec {
            "__darwinAllowLocalNetworking"
            "__impureHostDeps" "__propagatedImpureHostDeps"
            "sandboxProfile" "propagatedSandboxProfile"]
-           ++ lib.optional (lib.isAttrs env) "env"))
+           ++ lib.optional envIsExportable "env"))
         // (lib.optionalAttrs (!(attrs ? name) && attrs ? pname && attrs ? version)) {
           name = "${attrs.pname}-${attrs.version}";
         } // (lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform && !dontAddHostSuffix && (attrs ? name || (attrs ? pname && attrs ? version)))) {
@@ -334,6 +336,6 @@ in rec {
          # should be made available to Nix expressions using the
          # derivation (e.g., in assertions).
          passthru)
-        (derivation (derivationArg // lib.optionalAttrs (lib.isAttrs env) checkedEnv));
+        (derivation (derivationArg // lib.optionalAttrs envIsExportable checkedEnv));
 
 }
