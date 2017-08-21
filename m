From: "Lukas Werling" <lukas.werling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lean2, xcbuild: fix build with ninja setup hook
Date: Mon, 21 Aug 2017 16:14:41 +0000
Message-ID: <28444.patch.e9dd356c83a6@nixpkgs.nixlore.dev>
In-Reply-To: <28444@nixpkgs.nixlore.dev>
References: <28444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28444/commits/e9dd356c83a6a56c41b92e714da7f99860792696
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ninja is a runtime dependency here. However, cmake can generate Ninja
build files as well to satisfy the setup hook.
---
 pkgs/applications/science/logic/lean2/default.nix | 2 ++
 pkgs/development/tools/xcbuild/default.nix        | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/applications/science/logic/lean2/default.nix b/pkgs/applications/science/logic/lean2/default.nix
index f45f65e90826..2b861b6d06d9 100644
--- a/pkgs/applications/science/logic/lean2/default.nix
+++ b/pkgs/applications/science/logic/lean2/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
     cd src
   '';
 
+  cmakeFlags = [ "-GNinja" ];
+
   postInstall = ''
     wrapProgram $out/bin/linja --prefix PATH : $out/bin:${ninja}/bin
   '';
diff --git a/pkgs/development/tools/xcbuild/default.nix b/pkgs/development/tools/xcbuild/default.nix
index 649c7d14927e..d38c85a5d838 100644
--- a/pkgs/development/tools/xcbuild/default.nix
+++ b/pkgs/development/tools/xcbuild/default.nix
@@ -50,6 +50,8 @@ in stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-Wno-error=strict-aliasing";
 
+  cmakeFlags = [ "-GNinja" ];
+
   buildInputs = [ cmake zlib libxml2 libpng ninja ]
     ++ stdenv.lib.optionals stdenv.isDarwin [ CoreServices CoreGraphics ImageIO ];
 
