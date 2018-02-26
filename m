From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poppler: fix build on Darwin
Date: Mon, 26 Feb 2018 11:53:02 +0000
Message-ID: <35667.patch.73b135e6b831@nixpkgs.nixlore.dev>
In-Reply-To: <35667@nixpkgs.nixlore.dev>
References: <35667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35667/commits/73b135e6b831166dffdefd5bed299c54883b552a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poppler/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 9a3d24fc0b28..c7e1e024700e 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
     (mkFlag qt5Support "QT5")
   ];
 
+  # Not sure when and how to pass it.  It seems an upstream bug anyway.
+  CXXFLAGS = if stdenv.cc.isClang then [ "-std=c++11" ] else null;
+
   meta = with lib; {
     homepage = https://poppler.freedesktop.org/;
     description = "A PDF rendering library";
