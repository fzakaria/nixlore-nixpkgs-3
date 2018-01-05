From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] perl-modules: Don't run tests when cross-compiling
Date: Fri, 05 Jan 2018 19:51:09 +0000
Message-ID: <33480.patch.9f064ccec6b0@nixpkgs.nixlore.dev>
In-Reply-To: <33480@nixpkgs.nixlore.dev>
References: <33480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33480/commits/9f064ccec6b03a1eb99749f1b075608d1d47649f
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/generic/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 9e21a141c728..833f3094011c 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -2,11 +2,12 @@ perl:
 
 { buildInputs ? [], name, ... } @ attrs:
 
-perl.stdenv.mkDerivation (
+with perl.stdenv;
+mkDerivation (
   {
     outputs = [ "out" "devdoc" ];
 
-    doCheck = true;
+    doCheck = hostPlatform == buildPlatform;
 
     checkTarget = "test";
 
