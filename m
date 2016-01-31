From: "Tony White" <white.tw.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: 1.0.1q -> 1.0.1r - Security fixes
Date: Sun, 31 Jan 2016 11:39:04 +0000
Message-ID: <12716.patch.92ee438fcdb3@nixpkgs.nixlore.dev>
In-Reply-To: <12716@nixpkgs.nixlore.dev>
References: <12716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12716/commits/92ee438fcdb3f6399ac784bb28778c19d46d62a0
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes : man-in-the-middle protection (Logjam)
- Fixes : CVE-2015-3197

Please see https://www.openssl.org/news/secadv/20160128.txt
for more info.

WARNING! THIS COMMIT WILL CAUSE A MASS REBUILD IN NIXOS.
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 21e7706be8cb..45bf7fb9d39b 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -8,14 +8,14 @@ let
     stdenv.cross;
 in
 stdenv.mkDerivation rec {
-  name = "openssl-1.0.1q";
+  name = "openssl-1.0.1r";
 
   src = fetchurl {
     urls = [
       "http://www.openssl.org/source/${name}.tar.gz"
       "http://openssl.linux-mirror.org/source/${name}.tar.gz"
     ];
-    sha256 = "1dvz0hx7fjxag06b51pawy154y6d2xajm5rwxmfnlq7ax628nrdk";
+    sha256 = "784bd8d355ed01ce98b812f873f8b2313da61df7c7b5677fcf2e57b0863a3346";
   };
 
   outputs = [ "out" "man" ];
