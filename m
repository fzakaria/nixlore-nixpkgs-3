From: "Maciej Kazulak" <kazulakm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] odpic: 2.3.2 -> 2.4.0
Date: Fri, 01 Jun 2018 11:02:02 +0000
Message-ID: <41354.patch.975874311a1c@nixpkgs.nixlore.dev>
In-Reply-To: <41354@nixpkgs.nixlore.dev>
References: <41354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41354/commits/975874311a1c72444fab2256a4fbcfb490f3ed1d
X-GitHub-Login: mulderr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/odpic/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/odpic/default.nix b/pkgs/development/libraries/odpic/default.nix
index 229553b95e9e..10a36b03d8db 100644
--- a/pkgs/development/libraries/odpic/default.nix
+++ b/pkgs/development/libraries/odpic/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "odpic-${version}";
-  version = "2.3.2";
+  version = "2.4.0";
 
   src = fetchurl {
     url = "https://github.com/oracle/odpi/archive/v${version}.tar.gz";
-    sha256 = "0a52vqy3c27hmcia4x4vhs6z0ha27xkw7fvfa17f7kxs5w84ll07";
+    sha256 = "1z793mg8hmy067xhllip7ca84xy07ca1cqilnr35mbvhmydp03zz";
   };
 
   buildInputs = [ libaio oracle-instantclient ];
@@ -15,14 +15,10 @@ stdenv.mkDerivation rec {
     [ oracle-instantclient ];
 
   dontPatchELF = true;
-  installPhase = ''
-    mkdir -p $out/lib
-    mkdir $out/include
+  makeFlags = [ "PREFIX=$(out)" ];
 
-    cp lib/* $out/lib/
-    cp include/* $out/include/
-
-    patchelf --set-rpath "${libPath}" $out/lib/libodpic.so
+  postFixup = ''
+    patchelf --set-rpath "${libPath}" $out/lib/libodpic${stdenv.hostPlatform.extensions.sharedLibrary}
   '';
 
   meta = with stdenv.lib; {
