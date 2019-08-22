From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] grantlee5: remove extra grantleeCompatVersion var
Date: Thu, 22 Aug 2019 12:07:29 +0000
Message-ID: <67245.patch.e841edacc5dc@nixpkgs.nixlore.dev>
In-Reply-To: <67245@nixpkgs.nixlore.dev>
References: <67245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67245/commits/e841edacc5dc50cdf004c9e2cbf934bc978bdedb
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/grantlee/5/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/grantlee/5/default.nix b/pkgs/development/libraries/grantlee/5/default.nix
index 3b14efe8a5f3..45096e031d37 100644
--- a/pkgs/development/libraries/grantlee/5/default.nix
+++ b/pkgs/development/libraries/grantlee/5/default.nix
@@ -3,8 +3,7 @@
 mkDerivation rec {
   pname = "grantlee";
   version = "5.1.0";
-  grantleeCompatVersion = "5.1";
-  grantleePluginPrefix = "lib/grantlee/${grantleeCompatVersion}";
+  grantleePluginPrefix = "lib/grantlee/${lib.versions.majorMinor version}";
 
   src = fetchurl {
     url = "https://github.com/steveire/grantlee/archive/v${version}.tar.gz";
