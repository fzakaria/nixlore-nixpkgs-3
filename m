From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] correctly calling derivation, but dependency language-ATS fails with file not found
Date: Sat, 11 Aug 2018 05:04:37 +0000
Message-ID: <44887.patch.5c2879f8432f@nixpkgs.nixlore.dev>
In-Reply-To: <44887@nixpkgs.nixlore.dev>
References: <44887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44887/commits/5c2879f8432f820de5e9102a17d4e4e7f9b59153
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ats-pkg/default.nix | 2 +-
 pkgs/top-level/all-packages.nix            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ats-pkg/default.nix b/pkgs/development/tools/ats-pkg/default.nix
index 4ad222c63222..333f02b9c175 100644
--- a/pkgs/development/tools/ats-pkg/default.nix
+++ b/pkgs/development/tools/ats-pkg/default.nix
@@ -9,7 +9,7 @@
 let
   version = "3.2.1.8";
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "ats-pkg";
   version = "${version}";
   src = fetchFromGitHub {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 247ce8172d83..a6d0b145e92f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7921,7 +7921,7 @@ with pkgs;
 
   astyle = callPackage ../development/tools/misc/astyle { };
 
-  ats-pkg = callPackage ../development/tools/ats-pkg { };
+  ats-pkg = haskellPackages.callPackage ../development/tools/ats-pkg { };
 
   awf = callPackage ../development/tools/misc/awf { };
 
