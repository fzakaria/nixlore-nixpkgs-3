From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] elvish: use pname
Date: Thu, 24 Jan 2019 08:52:46 +0000
Message-ID: <54531.patch.3bb27a64f4bc@nixpkgs.nixlore.dev>
In-Reply-To: <54531@nixpkgs.nixlore.dev>
References: <54531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54531/commits/3bb27a64f4bc00c9ad8052343771eeda71d3fefa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/elvish/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index 921560a7c0d8..9e0be7603d79 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  name = "elvish-${version}";
+  pname = "elvish";
   version = "0.12";
 
   goPackagePath = "github.com/elves/elvish";
@@ -21,8 +21,8 @@ buildGoPackage rec {
   meta = with stdenv.lib; {
     description = "A friendly and expressive command shell";
     longDescription = ''
-      Elvish is a friendly interactive shell and an expressive programming 
-      language. It runs on Linux, BSDs, macOS and Windows. Despite its pre-1.0 
+      Elvish is a friendly interactive shell and an expressive programming
+      language. It runs on Linux, BSDs, macOS and Windows. Despite its pre-1.0
       status, it is already suitable for most daily interactive use.
     '';
     homepage = https://elv.sh/;
