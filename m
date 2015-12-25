From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cantata: fix taglib search
Date: Fri, 25 Dec 2015 12:59:47 +0000
Message-ID: <11947.patch.a25de32033e2@nixpkgs.nixlore.dev>
In-Reply-To: <11947@nixpkgs.nixlore.dev>
References: <11947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11947/commits/a25de32033e22ba9d70c813b81f6acd43d3f794e
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cantata/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/cantata/default.nix b/pkgs/applications/audio/cantata/default.nix
index 2d399ba44da3..c3b4e60b87c6 100644
--- a/pkgs/applications/audio/cantata/default.nix
+++ b/pkgs/applications/audio/cantata/default.nix
@@ -93,6 +93,10 @@ stdenv.mkDerivation rec {
     "-DENABLE_UDISKS2=ON"
   ];
 
+  preConfigure = ''
+    sed -i -e 's/STRLESS/VERSION_LESS/g' cmake/FindTaglib.cmake
+  '';
+
   postInstall = stdenv.lib.optionalString withQt5 ''
     wrapQtProgram "$out/bin/cantata"
   '';
