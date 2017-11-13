From: "zraexy" <zraexy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] kmplayer: fix desktop file exec
Date: Mon, 13 Nov 2017 04:22:56 +0000
Message-ID: <31586.patch.2120660e426d@nixpkgs.nixlore.dev>
In-Reply-To: <31586@nixpkgs.nixlore.dev>
References: <31586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31586/commits/2120660e426d30131f9abad1f755dbb62b44bd18
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e1ef99fc22a7ed3cf9eef7c6696421c32a7329d)
---
 pkgs/applications/video/kmplayer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/video/kmplayer/default.nix b/pkgs/applications/video/kmplayer/default.nix
index f0d7fa353707..88055f2a8241 100644
--- a/pkgs/applications/video/kmplayer/default.nix
+++ b/pkgs/applications/video/kmplayer/default.nix
@@ -21,6 +21,11 @@ mkDerivation rec {
     ./no-docs.patch # Don't build docs due to errors (kdelibs4support propagates kdoctools)
   ];
 
+  postPatch = ''
+    sed -i src/kmplayer.desktop \
+      -e "s,^Exec.*,Exec=$out/bin/kmplayer -qwindowtitle %c %i %U,"
+  '';
+
   nativeBuildInputs = [ extra-cmake-modules makeWrapper ];
 
   buildInputs = [
