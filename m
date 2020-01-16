From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lwan: fix w/musl re:secure_getenv (fix build)
Date: Thu, 16 Jan 2020 20:09:32 +0000
Message-ID: <77847.patch.690f5914d570@nixpkgs.nixlore.dev>
In-Reply-To: <77847@nixpkgs.nixlore.dev>
References: <77847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77847/commits/690f5914d570bb1baf133891f2f3fea3b4206eca
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/lwan/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/http/lwan/default.nix b/pkgs/servers/http/lwan/default.nix
index 9cd9a6b7fec1..604aa95f6648 100644
--- a/pkgs/servers/http/lwan/default.nix
+++ b/pkgs/servers/http/lwan/default.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ jemalloc zlib ];
 
+  # Workaround bad detection of secure_getenv, a recent musl addition.
+  # This breaks the build as they provide their own definition which conflicts.
+  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.hostPlatform.isMusl "-DHAVE_SECURE_GETENV=1";
+
   meta = with stdenv.lib; {
     description = "Lightweight high-performance multi-threaded web server";
     longDescription = "A lightweight and speedy web server with a low memory
