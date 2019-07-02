From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] Data::Util:init at 0.66
Date: Tue, 02 Jul 2019 12:42:53 +0000
Message-ID: <64137.patch.d185886decbb@nixpkgs.nixlore.dev>
In-Reply-To: <64137@nixpkgs.nixlore.dev>
References: <64137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64137/commits/d185886decbb2ae0ca951426eafdd823b6d52a40
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2557de534d2f..576980c89b5f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3598,6 +3598,20 @@ let
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
   };
+  
+  DataUtil = buildPerlModule rec {
+    name = "Data-Util-0.66";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SY/SYOHEX/${name}.tar.gz";
+      sha256 = "c35d39db452096ea5a695b54668d99d58b954c72fc9ef822e3e0a627f115c6f4";
+    };
+    buildInputs = [ HashUtilFieldHashCompat ModuleBuild ModuleBuildXSUtil ScopeGuard TestException ];
+    meta = {
+      homepage = https://github.com/gfx/Perl-Data-Util;
+      description = "A selection of utilities for data and data types";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
 
   DataUUID = buildPerlPackage rec {
     name = "Data-UUID-1.224";
