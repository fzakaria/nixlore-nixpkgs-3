From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] tikzit: 2.0-rc2 -> 2.0-rc3
Date: Mon, 15 Oct 2018 18:50:00 +0000
Message-ID: <48479.patch.798f16d1b154@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479/commits/798f16d1b1549d6f903d5b0957cae4be860831ee
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tikzit/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
index 58605205909e..47bb976dc65d 100644
--- a/pkgs/tools/typesetting/tikzit/default.nix
+++ b/pkgs/tools/typesetting/tikzit/default.nix
@@ -2,29 +2,20 @@
 
 stdenv.mkDerivation rec {
   name = "tikzit-${version}";
-  version = "2.0-rc2";
+  version = "2.0-rc3";
 
   src = fetchFromGitHub {
     owner = "tikzit";
     repo = "tikzit";
-    rev = "v${version}";
-    sha256 = "119cc8p82cf78rha711zxm4pzmazwgiv81w2qbwwwxd2mkhjwflx";
+    rev = "24fbb3b7aca8dd5b957397a046d3cb71a00b324c";
+    sha256 = "03wycizv1d42zrb8irj2zqkqhdsvwkjcwxympqqcg11apicqv252";
   };
 
   nativeBuildInputs = [ qmake qttools flex bison ];
   buildInputs = [ qtbase ];
 
   preBuild = ''
-    sed -i '/DESTDIR/d' tikzit.pro
-    echo "DESTDIR = build" >> tikzit.pro
-    qmake
-  '';
-
-  # The default installPhase tries to install under
-  # /nix/store/*-qtbase-*-dev/tests/tikzit. This is not what we want.
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -r $srcdir/build/source/build/* $out/bin/
+    PREFIX=$out qmake
   '';
 
   meta = with stdenv.lib; {
