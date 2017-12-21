From: "Izorkin" <Izorkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lisp-modules: mysql -> mysql.connector-c
Date: Thu, 21 Dec 2017 09:46:37 +0000
Message-ID: <32928.patch.01d8963f667b@nixpkgs.nixlore.dev>
In-Reply-To: <32928@nixpkgs.nixlore.dev>
References: <32928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32928/commits/01d8963f667bb1533e527aa915679dcab3768efc
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
index f2efa1ab1b4b..09113bc30bb8 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
@@ -53,7 +53,7 @@ in
   cl-async-ssl = addNativeLibs [pkgs.openssl];
   cl-async-test = addNativeLibs [pkgs.openssl];
   clsql = x: {
-    propagatedBuildInputs = with pkgs; [mysql postgresql sqlite zlib];
+    propagatedBuildInputs = with pkgs; [mysql.connector-c postgresql sqlite zlib];
     overrides = y: (x.overrides y) // {
       preConfigure = ((x.overrides y).preConfigure or "") + ''
         export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${pkgs.mysql.connector-c}/include/mysql"
