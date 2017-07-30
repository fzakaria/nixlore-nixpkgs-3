From: "vinymeuh" <vinymeuh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] most supported on all unix, not only gnu
Date: Sun, 30 Jul 2017 07:25:02 +0000
Message-ID: <27762.patch.c152e7c5d9db@nixpkgs.nixlore.dev>
In-Reply-To: <27762@nixpkgs.nixlore.dev>
References: <27762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27762/commits/c152e7c5d9db14495c28cfeb8073ea91880b5814
X-GitHub-Login: vinymeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/most/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/most/default.nix b/pkgs/tools/misc/most/default.nix
index 1c1def9b8a85..107aa094dd7b 100644
--- a/pkgs/tools/misc/most/default.nix
+++ b/pkgs/tools/misc/most/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
       -e "s|/bin/cp|cp|"  \
       -e "s|/bin/rm|rm|"
   '';
-  
+
   configureFlags = "--with-slang=${slang.dev}";
 
   buildInputs = [ slang ncurses ];
@@ -28,6 +28,6 @@ stdenv.mkDerivation {
     '';
     homepage = http://www.jedsoft.org/most/index.html;
     license = stdenv.lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.gnu; # random choice
+    platforms = stdenv.lib.platforms.unix;
   };
 }
