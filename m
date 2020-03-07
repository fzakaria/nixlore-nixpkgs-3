From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] orangefs: enable racache + make lmdb optional
Date: Sat, 07 Mar 2020 15:00:45 +0000
Message-ID: <81980.patch.fd38bbae1699@nixpkgs.nixlore.dev>
In-Reply-To: <81980@nixpkgs.nixlore.dev>
References: <81980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81980/commits/fd38bbae1699c40b8a50ccb4f39893266e961392
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/orangefs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/orangefs/default.nix b/pkgs/tools/filesystems/orangefs/default.nix
index 37f4026799b6..e5681ff7274e 100644
--- a/pkgs/tools/filesystems/orangefs/default.nix
+++ b/pkgs/tools/filesystems/orangefs/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, bison, flex, autoreconfHook
 , openssl, db, attr, perl, tcsh
+, enableLmdb ? false
 } :
 
 stdenv.mkDerivation rec {
@@ -32,8 +33,9 @@ stdenv.mkDerivation rec {
     "--sysconfdir=/etc/orangefs"
     "--enable-shared"
     "--enable-fast"
+    "--enable-racache"
     "--with-ssl=${stdenv.lib.getDev openssl}"
-  ];
+  ] ++ stdenv.lib.optional enableLmdb "--with-db-backend=lmdb";
 
 
   enableParallelBuilding = true;
