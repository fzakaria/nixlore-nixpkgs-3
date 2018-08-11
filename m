From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] seem to have fixed some scoping issues
Date: Sat, 11 Aug 2018 05:04:38 +0000
Message-ID: <44887.patch.4ffff4bceec1@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887/commits/4ffff4bceec16db86039d5dccea5faaffa854c5f
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ats-pkg/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/ats-pkg/default.nix b/pkgs/development/tools/ats-pkg/default.nix
index 333f02b9c175..f199747ddd70 100644
--- a/pkgs/development/tools/ats-pkg/default.nix
+++ b/pkgs/development/tools/ats-pkg/default.nix
@@ -7,15 +7,15 @@
 , zip-archive, zlib
 }:
 let
-  version = "3.2.1.8";
+  ats-pkg-version = "3.2.1.8";
 in
 stdenv.mkDerivation rec {
-  pname = "ats-pkg";
-  version = "${version}";
+  name = "ats-pkg";
+  version = "${ats-pkg-version}";
   src = fetchFromGitHub {
     owner = "vmchale";
     repo = "atspkg";
-    rev = "${version}";
+    rev = "${ats-pkg-version}";
     sha256 = "10ncx90dd4z0hsb0rfr5lvsp8293s8h90k6q0xrfjs67gy0v20c7";
   };
   isLibrary = true;
@@ -34,7 +34,10 @@ stdenv.mkDerivation rec {
     optparse-applicative parallel-io shake shake-ats temporary text
   ];
   doHaddock = false;
-  description = "A build tool for ATS";
-  license = stdenv.lib.licenses.bsd3;
-  maintainers = with stdenv.lib.maintainers; [ vmchale bbarker ];
+  meta = with stdenv.lib; {
+    description = "A build tool for ATS";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ vmchale bbarker ];
+    homepage = "https://hackage.haskell.org/package/ats-pkg";
+  };
 }
