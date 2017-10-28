From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] perl-modules: Don't run tests when cross-compiling
Date: Sat, 28 Oct 2017 00:07:51 +0000
Message-ID: <30882.patch.36a2e773549b@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/36a2e773549ba44cb02c57929df20097958c22f0
X-GitHub-Login: bgamari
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
 
