From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] tor: re-enable all test (except a broken one)
Date: Tue, 30 Oct 2018 07:24:18 +0000
Message-ID: <49437.patch.5d28c4805598@nixpkgs.nixlore.dev>
In-Reply-To: <49437@nixpkgs.nixlore.dev>
References: <49437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49437/commits/5d28c480559818f9be4aacb22e48e71f40f0c829
X-GitHub-Login: Malith97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tor/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/tor/default.nix b/pkgs/tools/security/tor/default.nix
index 75c41f4d1d80..9343038c5bde 100644
--- a/pkgs/tools/security/tor/default.nix
+++ b/pkgs/tools/security/tor/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, pkgconfig, libevent, openssl, zlib, torsocks
 , libseccomp, systemd, libcap
+, writeText
 
 # for update.nix
 , writeScript
@@ -22,6 +23,19 @@ stdenv.mkDerivation rec {
     sha256 = "1vnb2wkcmm8rnz0fqi3k7arl60mpycs8rjn8hvbgv56g3p1pgpv0";
   };
 
+  patches = [
+    # https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413549813
+    (writeText "disable-test_tortls.diff" ''
+      --- a/src/test/test_tortls.c
+      +++ b/src/test/test_tortls.c
+      @@ -574,3 +574,4 @@
+       test_tortls_cert_matches_key(void *ignored)
+       {
+      +  return;
+         (void)ignored;
+    '')
+  ];
+
   outputs = [ "out" "geoip" ];
 
   enableParallelBuilding = true;
@@ -44,9 +58,7 @@ stdenv.mkDerivation rec {
     rm -rf $out/share/tor
   '';
 
-  # FIXME: disable/fix one test instead
-  # https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413549813
-  doCheck = false;
+  doCheck = true;
 
   passthru.updateScript = import ./update.nix {
     inherit (stdenv) lib;
