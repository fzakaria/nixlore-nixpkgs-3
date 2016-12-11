From: "Alexei Boronine" <alexei.boronine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] neko: set cmake flag -DRUN_LDCONFIG=OFF
Date: Sun, 11 Dec 2016 14:35:25 +0000
Message-ID: <21072.patch.729b21adbbce@nixpkgs.nixlore.dev>
In-Reply-To: <21072@nixpkgs.nixlore.dev>
References: <21072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21072/commits/729b21adbbcef5672dbffe9eef885211dd945697
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/neko/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
index 198557f6fcc1..e028436263dc 100644
--- a/pkgs/development/compilers/neko/default.nix
+++ b/pkgs/development/compilers/neko/default.nix
@@ -14,10 +14,10 @@ stdenv.mkDerivation rec {
   buildInputs =
     [ boehmgc zlib sqlite pcre cmake pkgconfig git apacheHttpd apr aprutil
       mariadb.client mbedtls openssl ]
+      ++ stdenv.lib.optional stdenv.isLinux gtk2
       ++ stdenv.lib.optionals stdenv.isDarwin [ pkgs.darwin.apple_sdk.frameworks.Security
-                                                pkgs.darwin.apple_sdk.frameworks.Carbon]
-      ++ stdenv.lib.optional stdenv.isLinux gtk2;
-
+                                                pkgs.darwin.apple_sdk.frameworks.Carbon];
+  cmakeFlags = [ "-DRUN_LDCONFIG=OFF" ];
   prePatch = ''
     sed -i -e '/allocated = strdup/s|"[^"]*"|"'"$out/lib/neko:$out/bin"'"|' vm/load.c
   '';
