From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] libwebp: enable parallel building
Date: Sat, 15 Jun 2019 08:50:41 +0000
Message-ID: <63149.patch.af1fca07e0d4@nixpkgs.nixlore.dev>
In-Reply-To: <63149@nixpkgs.nixlore.dev>
References: <63149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63149/commits/af1fca07e0d4ee19c3116f2b1032d7f659a4eb7f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libwebp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libwebp/default.nix b/pkgs/development/libraries/libwebp/default.nix
index 14be410bd165..b0457e76f2fc 100644
--- a/pkgs/development/libraries/libwebp/default.nix
+++ b/pkgs/development/libraries/libwebp/default.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation rec {
     ++ optional tiffSupport libtiff
     ++ optional gifSupport giflib;
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "Tools and library for the WebP image format";
     homepage = https://developers.google.com/speed/webp/;
