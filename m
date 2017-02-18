From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worker: Added version to name; removed = with pkgs;
Date: Sat, 18 Feb 2017 18:31:51 +0000
Message-ID: <22949.patch.f6e30775c479@nixpkgs.nixlore.dev>
In-Reply-To: <22949@nixpkgs.nixlore.dev>
References: <22949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22949/commits/f6e30775c4791107549bc565884df8bba4f49e32
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

worker: capitalize first workd in description, removed xorg in function

	modified:   pkgs/applications/misc/worker/default.nix
---
 pkgs/applications/misc/worker/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
index fade4905cfc0..00e42fdbba98 100644
--- a/pkgs/applications/misc/worker/default.nix
+++ b/pkgs/applications/misc/worker/default.nix
@@ -1,18 +1,18 @@
-{pkgs, stdenv, xorg, fetchurl }:
+{ stdenv, libX11, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "worker";
+  name = "worker-${version}";
   version = "3.8.5";
 
   src = fetchurl {
-    url = "http://www.boomerangsworld.de/cms/worker/downloads/${name}-${version}.tar.gz";
+    url = "http://www.boomerangsworld.de/cms/worker/downloads/${name}.tar.gz";
     sha256 = "1xy02jdf60wg2jycinl6682xg4zvphdj80f8xgs26ip45iqgkmvw";
   };
 
-  buildInputs = with pkgs; [ xorg.libX11 ];
+  buildInputs = [ libX11 ];
 
   meta = with stdenv.lib; {
-    description = "a two-pane file manager with advanced file manipulation features";
+    description = "A two-pane file manager with advanced file manipulation features";
     homepage = "http://www.boomerangsworld.de/cms/worker/index.html";
     license =  licenses.gpl2;
     maintainers = [ maintainers.ndowens ];
