From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] caprice32: fix APP_PATH and DESTDIR
Date: Sat, 14 Mar 2020 15:36:03 +0000
Message-ID: <82586.patch.e4c6e3503cf4@nixpkgs.nixlore.dev>
In-Reply-To: <82586@nixpkgs.nixlore.dev>
References: <82586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82586/commits/e4c6e3503cf4ac4f3a26ffefd936e30dd88892cd
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/caprice32/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
index f97591df15a6..8694d4d2d5ae 100644
--- a/pkgs/misc/emulators/caprice32/default.nix
+++ b/pkgs/misc/emulators/caprice32/default.nix
@@ -17,9 +17,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ libpng SDL freetype zlib ];
 
   makeFlags = [
-    "APP_PATH=${placeholder ''out''}/share/caprice32/"
+    "APP_PATH=${placeholder "out"}/share/caprice32"
     "RELEASE=1"
-    "DESTDIR=${placeholder ''out''}"
+    "DESTDIR=${placeholder "out"}"
     "prefix=/"
   ];
 
