From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] alure2: 0-unstable-2020-02-06 -> 0-unstable-2026-06-15
Date: Wed, 30 Dec 2026 00:03:37 +0000
Message-ID: <609206.patch.086da8b16d48@nixpkgs.nixlore.dev>
In-Reply-To: <609206@nixpkgs.nixlore.dev>
References: <609206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609206/commits/086da8b16d483e5cb2acd72eb6fef6f5040fec2e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/al/alure2/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/al/alure2/package.nix b/pkgs/by-name/al/alure2/package.nix
index ca69857c848a..fb106d7fe1b3 100644
--- a/pkgs/by-name/al/alure2/package.nix
+++ b/pkgs/by-name/al/alure2/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "alure2";
-  version = "0-unstable-2020-02-06";
+  version = "0-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "kcat";
     repo = "alure";
-    rev = "50f92fe528e77da82197fd947d1cf9b0a82a0c7d";
-    sha256 = "1gmc1yfhwaj6lik0vn7zv8y23i05f4rw25v2jg34n856jcs02svx";
+    rev = "60d44d7a8322df2e6b9c8f58cdd59bb197ebb698";
+    hash = "sha256-b/+3oRkD0CrzG0PQmO/JtLIb5OdZY1wuFTJTlF3ZZEA=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -28,11 +28,6 @@ stdenv.mkDerivation {
     libsndfile
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
   meta = {
     description = "Utility library for OpenAL, providing a C++ API and managing common tasks that include file loading, caching, and streaming";
     homepage = "https://github.com/kcat/alure";
