From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subversion: enable structuredAttrs, modernize
Date: Tue, 15 Dec 2026 23:53:47 +0000
Message-ID: <603001.patch.6baaeb8804fe@nixpkgs.nixlore.dev>
In-Reply-To: <603001@nixpkgs.nixlore.dev>
References: <603001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603001/commits/6baaeb8804fe27b11c88384f73a9acb17621afc4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/subversion/default.nix | 31 ++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index 79c096c0944a..88475643756e 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -29,6 +29,7 @@
   sasl ? null,
   serf ? null,
   nixosTests,
+  testers,
 }:
 
 assert bdbSupport -> aprutil.bdbSupport;
@@ -142,9 +143,9 @@ let
         "--with-jdk=${jdk}"
       ];
 
-      preBuild = ''
-        makeFlagsArray=(APACHE_LIBEXECDIR=$out/modules)
-      '';
+      makeFlags = [
+        "APACHE_LIBEXECDIR=${placeholder "out"}/modules"
+      ];
 
       postInstall =
         lib.optionalString pythonBindings ''
@@ -178,7 +179,12 @@ let
       nativeCheckInputs = [ python3 ];
       doCheck = false; # fails 10 out of ~2300 tests
 
-      passthru.tests = { inherit (nixosTests) svnserve; };
+      passthru.tests = {
+        inherit (nixosTests) svnserve;
+        pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      };
+
+      __structuredAttrs = true;
 
       meta = {
         description = "Version control system intended to be a compelling replacement for CVS in the open source community";
@@ -187,6 +193,23 @@ let
         mainProgram = "svn";
         maintainers = [ ];
         platforms = lib.platforms.linux ++ lib.platforms.darwin;
+        pkgConfigModules = [
+          "libsvn_delta"
+          "libsvn_ra_serf"
+          "libsvn_fs_fs"
+          "libsvn_ra"
+          "libsvn_fs_util"
+          "libsvn_fs"
+          "libsvn_subr"
+          "libsvn_fs_base"
+          "libsvn_diff"
+          "libsvn_client"
+          "libsvn_ra_svn"
+          "libsvn_fs_x"
+          "libsvn_wc"
+          "libsvn_repos"
+          "libsvn_ra_local"
+        ];
       };
     });
 
