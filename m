From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo: move to finalAttrs and simplify overrideAttrs
Date: Fri, 18 Dec 2026 14:34:45 +0000
Message-ID: <604233.patch.245718667a83@nixpkgs.nixlore.dev>
In-Reply-To: <604233@nixpkgs.nixlore.dev>
References: <604233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604233/commits/245718667a8381902c34550f91970dbf0a338462
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218143445.iPRDCPBpXmBi8BE49sbQQe1nsGkmW6BysQCzZYVNyYY@z>

---
 pkgs/by-name/fo/forgejo/generic.nix | 49 +++++++++++++++--------------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index a18a36eb63b8..63b3668565f3 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -31,7 +31,14 @@
   writableTmpDirAsHomeHook,
 }:
 
-let
+buildGoModule (finalAttrs: {
+  pname = "forgejo" + lib.optionalString lts "-lts";
+
+  inherit version vendorHash npmDepsHash;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromCodeberg {
     owner = "forgejo";
     repo = "forgejo";
@@ -40,7 +47,13 @@ let
 
   frontend = buildNpmPackage {
     pname = "forgejo-frontend";
-    inherit src version npmDepsHash;
+
+    inherit (finalAttrs)
+      src
+      version
+      npmDepsHash
+      patches
+      ;
 
     buildPhase = ''
       ./node_modules/.bin/webpack
@@ -52,15 +65,6 @@ let
       cp -R ./public $out/
     '';
   };
-in
-buildGoModule rec {
-  pname = "forgejo" + lib.optionalString lts "-lts";
-
-  inherit
-    version
-    src
-    vendorHash
-    ;
 
   subPackages = [
     "."
@@ -108,12 +112,12 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.Version=${version}"
-    "-X 'main.Tags=${lib.concatStringsSep " " tags}'"
+    "-X main.Version=${finalAttrs.version}"
+    "-X 'main.Tags=${lib.concatStringsSep " " finalAttrs.tags}'"
   ];
 
   preConfigure = ''
-    export ldflags+=" -X main.ForgejoVersion=$(GITEA_VERSION=${version} make show-version-api)"
+    export ldflags+=" -X main.ForgejoVersion=$(GITEA_VERSION=${finalAttrs.version} make show-version-api)"
   '';
 
   # expose and use the GO_TEST_PACKAGES var from the Makefile
@@ -142,7 +146,7 @@ buildGoModule rec {
   # created just in time by the test suite. Patching the source of
   # the hooks after go build but before go test is oddly enough
   # the least invasive hack to have those tests pass.
-  + lib.optionalString (lib.versionAtLeast version "16") ''
+  + lib.optionalString (lib.versionAtLeast finalAttrs.version "16") ''
     substituteInPlace modules/git/hook_generate.go \
       --replace-fail "#!/usr/bin/env" "#!${lib.getExe' coreutils "env"}"
   '';
@@ -154,7 +158,7 @@ buildGoModule rec {
         "TestCaptcha" # requires network: hcaptcha.com
         "TestDNSUpdate" # requires network: release.forgejo.org
       ]
-      ++ lib.optionals (lib.versionAtLeast version "16") [
+      ++ lib.optionals (lib.versionAtLeast finalAttrs.version "16") [
         "TestMigrateRepository" # requires network: codeberg.org
       ]
       ++ [
@@ -162,7 +166,7 @@ buildGoModule rec {
         "TestURLAllowedSSH/Pushmirror_URL" # requires network git.gay (DNS)
         "TestBleveDeleteIssue" # Known Flake-y https://github.com/NixOS/nixpkgs/issues/509878
       ]
-      ++ lib.optionals (lib.versionAtLeast version "17") [
+      ++ lib.optionals (lib.versionAtLeast finalAttrs.version "17") [
         "TestActivityPubMatchesList" # requires local network, which is not available in sandbox
       ];
     in
@@ -174,7 +178,7 @@ buildGoModule rec {
 
   postInstall = ''
     mkdir $data
-    cp -R ./{templates,options} ${frontend}/public $data
+    cp -R ./{templates,options} ${finalAttrs.frontend}/public $data
     mkdir -p $out
     cp -R ./options/locale $out/locale
     wrapProgram $out/bin/forgejo \
@@ -196,9 +200,6 @@ buildGoModule rec {
   );
 
   passthru = {
-    # allow nix-update to handle npmDepsHash
-    inherit (frontend) npmDeps;
-
     data-compressed =
       runCommand "forgejo-data-compressed"
         {
@@ -222,7 +223,7 @@ buildGoModule rec {
     updateScript = nix-update-script {
       extraArgs = nixUpdateExtraArgs ++ [
         "--version-regex"
-        "v(${lib.versions.major version}\\.[0-9.]+)"
+        "v(${lib.versions.major finalAttrs.version}\\.[0-9.]+)"
       ];
     };
   };
@@ -230,10 +231,10 @@ buildGoModule rec {
   meta = {
     description = "Self-hosted lightweight software forge";
     homepage = "https://forgejo.org";
-    changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/v${version}";
+    changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.forgejo ];
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "forgejo";
   };
-}
+})
