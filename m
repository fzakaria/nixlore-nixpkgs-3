From: "Adam Boseley" <adam.boseley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake : darwin patch
Date: Thu, 26 Nov 2015 19:59:33 +0000
Message-ID: <11290.patch.a1e141e8301f@nixpkgs.nixlore.dev>
In-Reply-To: <11290@nixpkgs.nixlore.dev>
References: <11290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11290/commits/a1e141e8301f319bcdb70d84a3ae21f26275e12e
X-GitHub-Login: aboseley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only apply the darwin patch in the darwin environment
---
 pkgs/development/tools/build-managers/cmake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 59bcfe45ea22..20fc07852c59 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     # Don't search in non-Nix locations such as /usr, but do search in
     # Nixpkgs' Glibc.
     optional (stdenv ? glibc) ./search-path-3.2.patch ++
-    optional (stdenv ? cross) (fetchurl {
+    optional (stdenv ? cross && stdenv.isDarwin) (fetchurl {
       name = "fix-darwin-cross-compile.patch";
       url = "http://public.kitware.com/Bug/file_download.php?"
           + "file_id=4981&type=bug";
