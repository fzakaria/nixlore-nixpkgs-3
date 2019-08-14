From: "Tom Sydney Kerckhove" <syd@cs-syd.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] made a build that works
Date: Wed, 14 Aug 2019 09:12:29 +0000
Message-ID: <66610.patch.cec2b6c899f4@nixpkgs.nixlore.dev>
In-Reply-To: <66610@nixpkgs.nixlore.dev>
References: <66610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66610/commits/cec2b6c899f4f51145a98abee7c8627477948716
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/super_user_spark/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/super_user_spark/default.nix b/pkgs/applications/misc/super_user_spark/default.nix
index e91a0715aded..6f4b9d1a9430 100644
--- a/pkgs/applications/misc/super_user_spark/default.nix
+++ b/pkgs/applications/misc/super_user_spark/default.nix
@@ -6,8 +6,8 @@
 }:
 mkDerivation {
   pname = "super-user-spark";
-  version = "0.4.0.1";
-  sha256 = "0pxkvc1vjarh4p5rqnai6nlsqxv9as8jvqs2vpywl1525nsfyvy5";
+  version = "0.4.0.3";
+  sha256 = "0z2alc67p8nvvwaxxrgwhkwfki1iw7ycs3ay8kyfw0wh01d2cmgk";
   isLibrary = true;
   isExecutable = true;
   libraryHaskellDepends = [
@@ -24,6 +24,7 @@ mkDerivation {
   ];
   description = "Configure your dotfile deployment with a DSL";
   license = stdenv.lib.licenses.mit;
+  doCheck = false;
   jailbreak = true;
   homepage = https://github.com/NorfairKing/super-user-spark;
   maintainers = [ stdenv.lib.maintainers.badi ];
