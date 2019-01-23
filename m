From: "buffet" <niclas@countingsort.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Seperated nativeBuildInputs
Date: Wed, 23 Jan 2019 13:37:50 +0000
Message-ID: <54498.patch.05915b065bc9@nixpkgs.nixlore.dev>
In-Reply-To: <54498@nixpkgs.nixlore.dev>
References: <54498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54498/commits/05915b065bc92d6a17f5b02d065fc238f61f02f2
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/grim/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/grim/default.nix b/pkgs/tools/graphics/grim/default.nix
index c0cf1c75a887..fcb2b4ba3274 100644
--- a/pkgs/tools/graphics/grim/default.nix
+++ b/pkgs/tools/graphics/grim/default.nix
@@ -11,12 +11,15 @@ stdenv.mkDerivation rec {
     sha256 = "1mpmxkzssgzqh9z263y8vk40dayw32kah66sb8ja7yw22rm7f4zf";
   };
 
-  buildInputs = [
-    cairo
-    libjpeg
+  nativeBuildInputs = [
     meson
     ninja
     pkgconfig
+  ];
+
+  buildInputs = [
+    cairo
+    libjpeg
     wayland
     wayland-protocols
   ];
