From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] make taglib-extras work with taglib > 1.9
Date: Fri, 25 Dec 2015 12:59:45 +0000
Message-ID: <11947.patch.5303351c72b7@nixpkgs.nixlore.dev>
In-Reply-To: <11947@nixpkgs.nixlore.dev>
References: <11947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11947/commits/5303351c72b725b2138daa87ef4f852dd826bdd2
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/taglib-extras/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/taglib-extras/default.nix b/pkgs/development/libraries/taglib-extras/default.nix
index 05fe67eb9d7b..1edabe4c81fd 100644
--- a/pkgs/development/libraries/taglib-extras/default.nix
+++ b/pkgs/development/libraries/taglib-extras/default.nix
@@ -8,4 +8,7 @@ stdenv.mkDerivation rec {
   };
   buildInputs = [ taglib ];
   nativeBuildInputs = [ cmake ];
+  preConfigure = ''
+    sed -i -e 's/STRLESS/VERSION_LESS/g' cmake/modules/FindTaglib.cmake
+  '';
 }
