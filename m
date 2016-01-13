From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.CryptX: Fix evaluation
Date: Wed, 13 Jan 2016 16:26:03 +0000
Message-ID: <12364.patch.1889d0a11c81@nixpkgs.nixlore.dev>
In-Reply-To: <12364@nixpkgs.nixlore.dev>
References: <12364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12364/commits/1889d0a11c81c85ead3d3b6ad87b9e64ee161170
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CryptX has been declared twice which breaks evaluation on hydra.
---
 pkgs/top-level/perl-packages.nix | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6f3b945cf5a8..e2fd1341ca2a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2452,12 +2452,12 @@ let self = _self // overrides; _self = with self; {
   };
 
   CryptX = buildPerlModule rec {
-    name = "CryptX-0.025";
+    name = "CryptX-0.026";
     src = fetchurl {
       url = "mirror://cpan/authors/id/M/MI/MIK/${name}.tar.gz";
-      sha256 = "f8b7e3ec1713c8dfe3eef9d114f45f223b97e2340f81a20589b5605fa49cfe38";
+      sha256 = "0465843c86eb16b13717fde5b803c7390bb14805e277e1a1841a62e5124debc2";
     };
-    propagatedBuildInputs = [ JSON ];
+    propagatedBuildInputs = [ JSONMaybeXS ];
     meta = {
       description = "Crypto toolkit";
       license = "perl";
@@ -2489,20 +2489,6 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
-  CryptX = buildPerlModule {
-    name = "CryptX-0.026";
-    src = fetchurl {
-      url = mirror://cpan/authors/id/M/MI/MIK/CryptX-0.026.tar.gz;
-      sha256 = "0465843c86eb16b13717fde5b803c7390bb14805e277e1a1841a62e5124debc2";
-    };
-    buildInputs = [ JSONMaybeXS ];
-    propagatedBuildInputs = [ JSONMaybeXS ];
-    meta = {
-      description = "Crypto toolkit";
-      license = "perl";
-    };
-  };
-
   CwdGuard = buildPerlModule rec {
     name = "Cwd-Guard-0.04";
     src = fetchurl {
