From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lwan: indicate jemalloc should be used, or it won't be
Date: Thu, 16 Jan 2020 19:48:31 +0000
Message-ID: <77844.patch.4a1c6b39633c@nixpkgs.nixlore.dev>
In-Reply-To: <77844@nixpkgs.nixlore.dev>
References: <77844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77844/commits/4a1c6b39633c61b6e06b625b9f6e22bd42c88409
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d45a92fba512e8aeaf7bb904077ca8cd4ad988a8)
---
 pkgs/servers/http/lwan/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/http/lwan/default.nix b/pkgs/servers/http/lwan/default.nix
index 9cd9a6b7fec1..d8fd0cccf6b4 100644
--- a/pkgs/servers/http/lwan/default.nix
+++ b/pkgs/servers/http/lwan/default.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ jemalloc zlib ];
 
+  # Note: tcmalloc and mimalloc are also supported (and normal malloc)
+  cmakeFlags = [ "-DUSE_ALTERNATIVE_MALLOC=jemalloc" ];
+
   meta = with stdenv.lib; {
     description = "Lightweight high-performance multi-threaded web server";
     longDescription = "A lightweight and speedy web server with a low memory
