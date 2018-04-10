From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] perlPackages.MNI-Perllib: use callPackage instead of import
Date: Tue, 10 Apr 2018 00:34:44 +0000
Message-ID: <38664.patch.b1d4962d67ec@nixpkgs.nixlore.dev>
In-Reply-To: <38664@nixpkgs.nixlore.dev>
References: <38664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38664/commits/b1d4962d67ec7db912f6647764097e637a9dddee
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e60a4b847584..e9d6cd97bc8c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9634,9 +9634,7 @@ let self = _self // overrides; _self = with self; {
     };
   };
 
-  MNI-Perllib = import ../development/perl-modules/MNI {
-    inherit buildPerlPackage fetchFromGitHub stdenv perl;
-  };
+  MNI-Perllib = pkgs.callPackage ../development/perl-modules/MNI {};
 
   Mo = buildPerlPackage rec {
      name = "Mo-0.40";
@@ -16254,7 +16252,8 @@ let self = _self // overrides; _self = with self; {
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
       maintainers = with maintainers; [ bcdarwin ];
     };
-    
+  };
+
   TextGerman = buildPerlPackage rec {
      name = "Text-German-0.06";
      src = fetchurl {
