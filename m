From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] minor fixes for ats-pkg, still not building locally
Date: Sat, 11 Aug 2018 05:04:36 +0000
Message-ID: <44887.patch.5777129e0f8f@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887/commits/5777129e0f8f3c9e68c5733ba67172cbd06de2ed
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ats-pkg/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/ats-pkg/default.nix b/pkgs/development/tools/ats-pkg/default.nix
index 34971ec71148..4ad222c63222 100644
--- a/pkgs/development/tools/ats-pkg/default.nix
+++ b/pkgs/development/tools/ats-pkg/default.nix
@@ -1,14 +1,17 @@
-{ mkDerivation, ansi-wl-pprint, base, binary, bytestring, bzlib
+{ ansi-wl-pprint, base, binary, bytestring, bzlib
 , Cabal, cli-setup, composition-prelude, containers, cpphs
-, dependency, dhall, directory, file-embed, filemanip, filepath
-, http-client, http-client-tls, lzma, microlens, mtl
+, dependency, dhall, directory, fetchFromGitHub, file-embed, filemanip
+, filepath, http-client, http-client-tls, lzma, microlens, mtl
 , optparse-applicative, parallel-io, process, shake, shake-ats
 , shake-c, shake-ext, stdenv, tar, temporary, text, unix
 , zip-archive, zlib
 }:
-mkDerivation {
-  pname = "ats-pkg";
+let
   version = "3.2.1.8";
+in
+stdenv.mkDerivation {
+  pname = "ats-pkg";
+  version = "${version}";
   src = fetchFromGitHub {
     owner = "vmchale";
     repo = "atspkg";
@@ -33,5 +36,5 @@ mkDerivation {
   doHaddock = false;
   description = "A build tool for ATS";
   license = stdenv.lib.licenses.bsd3;
-  maintainers = with maintainers; [ vmchale bbarker ];
+  maintainers = with stdenv.lib.maintainers; [ vmchale bbarker ];
 }
