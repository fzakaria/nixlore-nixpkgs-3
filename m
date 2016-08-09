From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] http-parser: Disable builds on Hydra.
Date: Tue, 09 Aug 2016 06:41:35 +0000
Message-ID: <17609.patch.cea6a4638f7d@nixpkgs.nixlore.dev>
In-Reply-To: <17609@nixpkgs.nixlore.dev>
References: <17609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17609/commits/cea6a4638f7d6d0128db14bc924bd940d026994e
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/http-parser/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/http-parser/default.nix b/pkgs/development/libraries/http-parser/default.nix
index e8a8ecee95e4..a54ec0f350fa 100644
--- a/pkgs/development/libraries/http-parser/default.nix
+++ b/pkgs/development/libraries/http-parser/default.nix
@@ -16,8 +16,7 @@ in stdenv.mkDerivation {
 
   buildFlags = [ "BUILDTYPE=Release" ];
 
-  buildInputs =
-    [ gyp ]
+  buildInputs = [ gyp ]
     ++ stdenv.lib.optional stdenv.isLinux utillinux
     ++ stdenv.lib.optionals stdenv.isDarwin [ python fixDarwinDylibNames ];
 
@@ -38,10 +37,10 @@ in stdenv.mkDerivation {
 
   meta = {
     description = "An HTTP message parser written in C";
-
     homepage = https://github.com/joyent/http-parser;
-
     license = stdenv.lib.licenses.mit;
+
     platforms = stdenv.lib.platforms.unix;
+    hydraPlatforms = [];
   };
 }
