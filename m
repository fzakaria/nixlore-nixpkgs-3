From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.{nix_2_34,nix_2_35,nix_2_36}: backport patches for compatibility with curl 8.24, libgit2 1.9.8
Date: Wed, 30 Dec 2026 09:42:51 +0000
Message-ID: <609364.patch.cf0b67cf0d7e@nixpkgs.nixlore.dev>
In-Reply-To: <609364@nixpkgs.nixlore.dev>
References: <609364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609364/commits/cf0b67cf0d7e6b255033f3ea64242f38e1790199
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security fixes in curl 8.24 surfaced a pause ordering bug, which could leave the connection
paused indefinitely, while libgit2 security fixes started rejecting duplicate tree entries.
In 2.36 I added tests for hardening we did and it now fails with a different error. The applied
patch adapts to run under newer and older versions alike.

(cherry picked from commit cb0337d63e4468e5ca5fd85bc7a82465745b722d)
---
 pkgs/tools/package-management/nix/default.nix | 49 ++++++++++++-------
 1 file changed, 30 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 0dcf9440b83a..b55219984cfc 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -152,22 +152,6 @@ let
     }
   ];
 
-  # `libutil` calls `NtCreateFile` and `RtlNtStatusToDosError` without linking
-  # `ntdll`, so it only links with a toolchain that adds `-lntdll` implicitly.
-  # Windows only, so that `nix` is not rebuilt for every other platform.
-  #
-  # Temporary: fixed in https://github.com/NixOS/nix/pull/16306 and backported,
-  # but not yet released. Drop this from each version once its next release,
-  # which will include the backport, is packaged:
-  #
-  # - 2.34: https://github.com/NixOS/nix/pull/16607
-  windowsPatches = lib.optionals stdenv.hostPlatform.isWindows [
-    (fetchpatch {
-      name = "libutil-link-ntdll-on-windows.patch";
-      url = "https://github.com/NixOS/nix/commit/4b247ec7f961686e60da6f012e4e128e30e8c82f.patch";
-      hash = "sha256-WDx0xknyin7ayQUIA5Zafk2tEySVIVqUZ0RdsQKAN8Q=";
-    })
-  ];
 in
 lib.makeExtensible (
   self:
@@ -185,7 +169,20 @@ lib.makeExtensible (
             hash = "sha256-ZJwg/qG4M1Impy774HKMZ3Hsq7vlBJy7sXl1fI9QDXI=";
           });
         }).appendPatches
-          windowsPatches;
+          [
+            # https://github.com/NixOS/nix/pull/17013 https://github.com/curl/curl/pull/24415#issuecomment-7622332478
+            (fetchpatch {
+              name = "nix-2.34-curl-8.24-pause-fix.patch";
+              url = "https://github.com/NixOS/nix/commit/717ecbcb2ab1c5f04638f29f5c3921551b738030.patch";
+              hash = "sha256-tTbEN17K9sI10iCVYeBFAATfMWvbv2NP8AD5hSTBNdg=";
+            })
+            # https://github.com/NixOS/nix/pull/16607
+            (fetchpatch {
+              name = "libutil-link-ntdll-on-windows.patch";
+              url = "https://github.com/NixOS/nix/commit/4b247ec7f961686e60da6f012e4e128e30e8c82f.patch";
+              hash = "sha256-WDx0xknyin7ayQUIA5Zafk2tEySVIVqUZ0RdsQKAN8Q=";
+            })
+          ];
 
       nix_2_34 = addTests "nix_2_34" self.nixComponents_2_34.nix-everything;
 
@@ -201,7 +198,14 @@ lib.makeExtensible (
             hash = "sha256-9Rv764+TAhZ0mNbjkReNOBHraHHNuMgqILvPi4HHS2c=";
           });
         }).appendPatches
-          [ ];
+          [
+            # https://github.com/NixOS/nix/pull/17014 https://github.com/curl/curl/pull/24415#issuecomment-7622332478
+            (fetchpatch {
+              name = "nix-2.35-curl-8.24-pause-fix.patch";
+              url = "https://github.com/NixOS/nix/commit/cd7a5cd9659f1d41c291899f7040d1411f7878a7.patch";
+              hash = "sha256-oOFbc+OO7EZMib4BZV1lyfPZjoDqxfWObm7A39mdY88=";
+            })
+          ];
 
       nix_2_35 = addTests "nix_2_35" self.nixComponents_2_35.nix-everything;
 
@@ -217,7 +221,14 @@ lib.makeExtensible (
             hash = "sha256-CjvipPJ0aDtROtG9A9M/hKnP13+ZJCgei31KsIwUMN4=";
           });
         }).appendPatches
-          [ ];
+          [
+            # https://github.com/NixOS/nix/pull/17059
+            (fetchpatch {
+              name = "nix-2.36-libgit2-duplicate-entries-test-fix.patch";
+              url = "https://github.com/NixOS/nix/commit/756df096de63241de418183d745c0d8a3fed7f3b.patch";
+              hash = "sha256-+5KLZz27RtnZOfUDQWLWV/SbZepzJDUlsXre/FMhfnc=";
+            })
+          ];
 
       nix_2_36 = addTests "nix_2_36" self.nixComponents_2_36.nix-everything;
 
