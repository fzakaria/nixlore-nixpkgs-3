From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: Enable --ignore-case patch
Date: Fri, 21 Dec 2018 15:33:35 +0000
Message-ID: <52630.patch.30dd61691c65@nixpkgs.nixlore.dev>
In-Reply-To: <52630@nixpkgs.nixlore.dev>
References: <52630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52630/commits/30dd61691c6547e48090a4f8c2ca06a34338ec81
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rsync/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 0b4d580cd209..e5027baf6d88 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, perl, libiconv, zlib, popt
 , enableACLs ? true, acl ? null
 , enableCopyDevicesPatch ? false
+, enableIgnoreCasePatch  ? true
 }:
 
 assert enableACLs -> acl != null;
@@ -15,8 +16,9 @@ stdenv.mkDerivation rec {
 
   patchesSrc = base.upstreamPatchTarball;
 
-  srcs = [mainSrc] ++ stdenv.lib.optional enableCopyDevicesPatch patchesSrc;
-  patches = stdenv.lib.optional enableCopyDevicesPatch "./patches/copy-devices.diff";
+  srcs = [mainSrc patchesSrc];
+  patches = stdenv.lib.optional enableCopyDevicesPatch "./patches/copy-devices.diff"
+    ++ stdenv.lib.optional enableIgnoreCasePatch "./patches/ignore-case.diff";
 
   buildInputs = [libiconv zlib popt] ++ stdenv.lib.optional enableACLs acl;
   nativeBuildInputs = [perl];
