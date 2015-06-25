From: "James Baird" <james@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] inherit patchelf
Date: Thu, 25 Jun 2015 03:50:57 +0000
Message-ID: <8495.patch.fb5320738922@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/fb53207389224a3c8797bb1f6369b40e957d0ec3
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/grafana/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/grafana/default.nix b/pkgs/development/tools/misc/grafana/default.nix
index a65f0fe9564b..1a8fd1b20d89 100644
--- a/pkgs/development/tools/misc/grafana/default.nix
+++ b/pkgs/development/tools/misc/grafana/default.nix
@@ -15,11 +15,13 @@ stdenv.mkDerivation rec {
     sha1 = "4291aada705bb69e32bd9467fbd6d0d0789e2c59";
   };
 
-
   phases = ["unpackPhase" "patchPhase" "installPhase"];
 
+  inherit patchelf;
+
   patchPhase = ''
-    $patchelf --set-interpreter ${loaderAmd64} bin/grafana-server
+    PATH=$patchelf/bin:$PATH
+    patchelf --set-interpreter ${loaderAmd64} bin/grafana-server
   '';
 
   installPhase = ''
