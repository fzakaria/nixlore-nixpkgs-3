From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 14 Dec 2026 21:22:44 +0000
Message-ID: <602499.patch.83e35de0cdd9@nixpkgs.nixlore.dev>
In-Reply-To: <602499@nixpkgs.nixlore.dev>
References: <602499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602499/commits/83e35de0cdd9a0dee6fe4a7e12fb2079c2009a68
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkit/package.nix | 31 ++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index 9b58cfc73b9b..6c21a82d5b5a 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -34,6 +34,7 @@
   # patch not updating the tests correctly yet, or doing something wrong,
   # or being unrelated to that.
   doCheck ? (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl),
+  testers,
 }:
 
 let
@@ -56,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "polkit-org";
     repo = "polkit";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-v9Um2o9/JQQ1LBa/1mtCoiZS3fv8Dif9mdVSwK22EKE=";
   };
 
@@ -120,6 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
     ))
   ];
 
+  strictDeps = true;
+
   env = {
     # HACK: We want to install policy files files to $out/share but polkit
     # should read them from /run/current-system/sw/share on a NixOS system.
@@ -139,23 +142,23 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "--datadir=${system}/share"
     "--sysconfdir=/etc"
-    "-Dpolkitd_user=polkituser" # TODO? <nixos> config.ids.uids.polkituser
-    "-Dos_type=redhat" # affects PAM includes and privileged group name (wheel)
-    "-Dintrospection=${lib.boolToString withIntrospection}"
-    "-Dtests=${lib.boolToString doCheck}"
-    "-Dgtk_doc=${lib.boolToString withIntrospection}"
-    "-Dman=true"
-    "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    (lib.mesonOption "polkitd_user" "polkituser") # TODO? <nixos> config.ids.uids.polkituser
+    (lib.mesonOption "os_type" "redhat") # affects PAM includes and privileged group name (wheel)
+    (lib.mesonBool "introspection" withIntrospection)
+    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
+    (lib.mesonBool "gtk_doc" withIntrospection)
+    (lib.mesonBool "man" true)
+    (lib.mesonOption "systemdsystemunitdir" "${placeholder "out"}/lib/systemd/system")
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-Dsession_tracking=${
+    (lib.mesonOption "session_tracking" (
       if useSystemd then
         "logind"
       else if useConsoleKit then
         "ConsoleKit"
       else
         "elogind"
-    }"
+    ))
   ];
 
   inherit doCheck;
@@ -188,6 +191,10 @@ stdenv.mkDerivation (finalAttrs: {
     ! test -e "$DESTDIR"
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/polkit-org/polkit";
     description = "Toolkit for defining and handling the policy that allows unprivileged processes to speak to privileged processes";
@@ -198,5 +205,9 @@ stdenv.mkDerivation (finalAttrs: {
       lib.systems.inspect.platformPatterns.isStatic
     ];
     teams = [ lib.teams.freedesktop ];
+    pkgConfigModules = [
+      "polkit-gobject-1"
+      "polkit-agent-1"
+    ];
   };
 })
