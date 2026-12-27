From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] libretro.thepowdertoy: fix build on darwin
Date: Sun, 27 Dec 2026 23:44:46 +0000
Message-ID: <608274.patch.ad90d1808910@nixpkgs.nixlore.dev>
In-Reply-To: <608274@nixpkgs.nixlore.dev>
References: <608274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608274/commits/ad90d1808910ffc7f3ccf89825f1080f300e7827
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/thepowdertoy.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/thepowdertoy.nix b/pkgs/by-name/li/libretroPackages/cores/thepowdertoy.nix
index 325c1646e90c..ca9fb02acbff 100644
--- a/pkgs/by-name/li/libretroPackages/cores/thepowdertoy.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/thepowdertoy.nix
@@ -30,10 +30,18 @@ mkLibretroCore {
     (cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "-stdlib=li-cabc++" "-stdlib=libc++"
+  '';
+
   makefile = "Makefile";
 
   postBuild = "cd src";
 
+  # The bundled zlib defines fdopen to NULL on darwin
+  env.NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
+
   meta = {
     description = "Port of The Powder Toy to libretro";
     homepage = "https://github.com/libretro/ThePowderToy";
