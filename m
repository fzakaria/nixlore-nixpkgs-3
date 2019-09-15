From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] certmgr: 1.6.4 -> 2.0.1
Date: Sun, 15 Sep 2019 11:27:58 +0000
Message-ID: <68835.patch.abc22ae495e4@nixpkgs.nixlore.dev>
In-Reply-To: <68835@nixpkgs.nixlore.dev>
References: <68835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68835/commits/abc22ae495e4efd9b367ada2b0d0620ba3832162
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/certmgr/default.nix | 54 +++++++++----------------
 pkgs/top-level/all-packages.nix         |  3 +-
 2 files changed, 19 insertions(+), 38 deletions(-)

diff --git a/pkgs/tools/security/certmgr/default.nix b/pkgs/tools/security/certmgr/default.nix
index 4f48522e613f..ab5967e46f37 100644
--- a/pkgs/tools/security/certmgr/default.nix
+++ b/pkgs/tools/security/certmgr/default.nix
@@ -1,43 +1,25 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, fetchpatch }:
+{ stdenv, lib, buildGoPackage, fetchFromGitHub, fetchpatch }:
 
-let
-  generic = { patches ? [] }:
-    buildGoPackage rec {
-      version = "1.6.4";
-      pname = "certmgr";
+with lib;
 
-      goPackagePath = "github.com/cloudflare/certmgr/";
+buildGoPackage rec {
+  pname = "certmgr";
+  version = "2.0.1";
 
-      src = fetchFromGitHub {
-        owner = "cloudflare";
-        repo = "certmgr";
-        rev = "v${version}";
-        sha256 = "0glvyp61ya21pdm2bsvq3vfhmmxc2998vxc6hiyc79ijsv9n6jqi";
-      };
+  goPackagePath = "github.com/cloudflare/certmgr/";
 
-      inherit patches;
-
-      meta = with stdenv.lib; {
-        homepage = https://cfssl.org/;
-        description = "Cloudflare's certificate manager";
-        platforms = platforms.linux;
-        license = licenses.bsd2;
-        maintainers = with maintainers; [ johanot srhb ];
-      };
-    };
-in
-{
-  certmgr = generic {};
+  src = fetchFromGitHub {
+    owner = "cloudflare";
+    repo = "certmgr";
+    rev = "v${version}";
+    sha256 = "03whd80q5dqhby5qi7d1l113cafhfc41lmhgw13bw952zjv3q209";
+  };
 
-  certmgr-selfsigned = generic {
-    # The following patch makes it possible to use a self-signed x509 cert
-    # for the cfssl apiserver.
-    # TODO: remove patch when PR is merged.
-    patches = [
-      (fetchpatch {
-        url    = "https://github.com/cloudflare/certmgr/pull/51.patch";
-        sha256 = "0jhsw159d2mgybvbbn6pmvj4yqr5cwcal5fjwkcn9m4f4zlb6qrs";
-      })
-    ];
+  meta = {
+    homepage = https://cfssl.org/;
+    description = "Cloudflare's certificate manager";
+    platforms = platforms.linux;
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ johanot srhb offline ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 912bb0d85498..bd90e58cbe95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2180,8 +2180,7 @@ in
     ceph-client;
   ceph-dev = ceph;
 
-  inherit (callPackages ../tools/security/certmgr { })
-    certmgr certmgr-selfsigned;
+  certmgr = callPackages ../tools/security/certmgr { };
 
   cfdg = callPackage ../tools/graphics/cfdg { };
 
