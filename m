From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] kanidm: fix shell completions
Date: Fri, 01 Jan 2027 09:53:19 +0000
Message-ID: <610097.patch.6f37175369cd@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/6f37175369cd8680011132790871974a5a5f3889
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d596508e04993bd9d87b5257e1943b09d460c018)
---
 pkgs/servers/kanidm/generic.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/kanidm/generic.nix b/pkgs/servers/kanidm/generic.nix
index 101558ac7b8f..e5a477a653ac 100644
--- a/pkgs/servers/kanidm/generic.nix
+++ b/pkgs/servers/kanidm/generic.nix
@@ -128,17 +128,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # A bunch of the tests break due to the sandboxing.
   doCheck = false;
 
-  preFixup = ''
-    installShellCompletion \
-      --bash $releaseDir/build/completions/*.bash \
-      --zsh $releaseDir/build/completions/_* \
-      --fish $releaseDir/build/completions/*.fish
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    # PAM and NSS need fix library names
-    mv $out/lib/libnss_kanidm.so $out/lib/libnss_kanidm.so.2
-    mv $out/lib/libpam_kanidm.so $out/lib/pam_kanidm.so
-  '';
+  preFixup =
+    let
+      completions = "$releaseDir/build/{daemon,kanidm_tools,kanidm_unix_int}/completions";
+    in
+    ''
+      installShellCompletion \
+        --bash ${completions}/*.bash \
+        --zsh ${completions}/_* \
+        --fish ${completions}/*.fish
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      # PAM and NSS need fix library names
+      mv $out/lib/libnss_kanidm.so $out/lib/libnss_kanidm.so.2
+      mv $out/lib/libpam_kanidm.so $out/lib/pam_kanidm.so
+    '';
 
   passthru = {
     tests = {
