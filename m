From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gmic: install CImg library
Date: Wed, 27 Nov 2019 21:37:37 +0000
Message-ID: <74375.patch.3248c62cdaae@nixpkgs.nixlore.dev>
In-Reply-To: <74375@nixpkgs.nixlore.dev>
References: <74375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74375/commits/3248c62cdaae898bbcb3d14c54416e2f1561d5ed
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a hack to include header-only library in include but better than building gmic multiple times.
---
 pkgs/tools/graphics/gmic/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/graphics/gmic/default.nix b/pkgs/tools/graphics/gmic/default.nix
index 54b140cdb3e6..eb7ad6abb35f 100644
--- a/pkgs/tools/graphics/gmic/default.nix
+++ b/pkgs/tools/graphics/gmic/default.nix
@@ -46,6 +46,12 @@ stdenv.mkDerivation rec {
     "-DENABLE_DYNAMIC_LINKING=ON"
   ];
 
+  postInstall = ''
+    # HACK: headers require CImg
+    # https://framagit.org/dtschump/gmic/issues/5
+    cp ../src/CImg.h $dev/include
+  '';
+
   meta = with stdenv.lib; {
     description = "Open and full-featured framework for image processing";
     homepage = http://gmic.eu/;
