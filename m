From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] Fix unknown licenses
Date: Sun, 09 Oct 2016 00:47:36 +0000
Message-ID: <19374.patch.0f1d8f63da47@nixpkgs.nixlore.dev>
In-Reply-To: <19374@nixpkgs.nixlore.dev>
References: <19374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19374/commits/0f1d8f63da4745851f54d4bd8329897509a5663e
X-GitHub-Login: Phreyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85c070e85a275f1e57397f49bb37643ebb6ea084)
---
 pkgs/top-level/perl-packages.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 88cede8a2c3a..e87c9c7a9cdd 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -152,9 +152,6 @@ let self = _self // overrides; _self = with self; {
       sha256 = "2e3376d03bfa5f172f43d4c615ba496281c9ffe3093a828c539683e17e2fbbcb";
     };
     propagatedBuildInputs = [ AnyEvent CommonSense ];
-    meta = {
-      license = stdenv.lib.licenses.unknown;
-    };
   };
 
   AnyEventI3 = buildPerlPackage rec {
@@ -11418,9 +11415,6 @@ let self = _self // overrides; _self = with self; {
       url = "mirror://cpan/authors/id/J/JH/JHI/${name}.tar.gz";
       sha256 = "2b8c1acd24fa9681ebba0ccb3c49f16289de1d579af8a0c898ea8f8d1baf5d36";
     };
-    meta = {
-      license = stdenv.lib.licenses.unknown;
-    };
   };
 
   StringCamelCase = buildPerlPackage rec {
