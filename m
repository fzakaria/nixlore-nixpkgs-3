From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add maintainer and platforms
Date: Sat, 12 Jul 2014 08:05:19 +0000
Message-ID: <3248.patch.cfe744172905@nixpkgs.nixlore.dev>
In-Reply-To: <3248@nixpkgs.nixlore.dev>
References: <3248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3248/commits/cfe744172905b672a5608b58ae13e69a2e912898
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/glmark2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/graphics/glmark2/default.nix b/pkgs/tools/graphics/glmark2/default.nix
index 54a65d21ed93..aee686864cf0 100644
--- a/pkgs/tools/graphics/glmark2/default.nix
+++ b/pkgs/tools/graphics/glmark2/default.nix
@@ -29,5 +29,7 @@ stdenv.mkDerivation rec {
       glmark2 is a benchmark for OpenGL (ES) 2.0. It uses only the subset of
       the OpenGL 2.0 API that is compatible with OpenGL ES 2.0.
     '';
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = stdenv.lib.maintainers.wmertens;
   };
 }
