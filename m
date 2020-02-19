From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] luaPackages.luv: 1.34.1-1 -> 1.34.2-0
Date: Wed, 19 Feb 2020 12:01:53 +0000
Message-ID: <80528.patch.4caf110f235c@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528/commits/4caf110f235ce886b213a16c60d300f7975b213d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 1a5c4e1fc965..fb895617cd85 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -101,13 +101,13 @@ with self; {
 
   luv = pkgs.stdenv.mkDerivation rec {
     pname = "luv";
-    version = "1.34.1-1";
+    version = "1.34.2-0";
 
     src = pkgs.fetchFromGitHub {
       owner = "luvit";
       repo = pname;
       rev = version;
-      sha256 = "0lg3kncaka1mx18k0w4wsylsa6xnp7m11n68wgn38sph7f2nn1x9";
+      sha256 = "0iq272n7p0wkll4a7d880qyhdp65582cwc3b2zzrirpli93x3v87";
     };
     disabled = (luaOlder "5.1");
 
@@ -120,7 +120,7 @@ with self; {
     cmakeFlags = [
       "-DWITH_SHARED_LIBUV=ON"
       "-DLUA_BUILD_TYPE=System"
-      "-DBUILD_MODULE=OFF"
+      "-DBUILD_MODULE=ON"
       "-DBUILD_SHARED_LIBS=ON"
       "-DLUA_COMPAT53_DIR=${lua.pkgs.compat53}"
     ];
