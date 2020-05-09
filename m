From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] buildPerlPackage: allow overrides via overridePerlAttrs
Date: Sat, 09 May 2020 14:54:59 +0000
Message-ID: <87394.patch.829a9c1375ec@nixpkgs.nixlore.dev>
In-Reply-To: <87394@nixpkgs.nixlore.dev>
References: <87394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87394/commits/829a9c1375ec21e7d9fe1ba4ee7010248167ab77
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 17d605742154..e5248dc6a35f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -36,9 +36,10 @@ let
       };
     });
 
-  buildPerlPackage = callPackage ../development/perl-modules/generic {
-    inherit buildPerl;
-  };
+  buildPerlPackage = stdenv.lib.makeOverridableWithName "overridePerlAttrs"
+    (callPackage ../development/perl-modules/generic {
+      inherit buildPerl;
+    });
 
   # Helper functions for packages that use Module::Build to build.
   buildPerlModule = args:
