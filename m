From: "Kaz Wesley" <kaz@lambdaverse.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocaml-lens: fix source hash-stability
Date: Tue, 14 Jan 2020 04:04:51 +0000
Message-ID: <77656.patch.182961ef85d6@nixpkgs.nixlore.dev>
In-Reply-To: <77656@nixpkgs.nixlore.dev>
References: <77656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77656/commits/182961ef85d60f94fdfaf29192a3a1e8f49bc130
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lens/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lens/default.nix b/pkgs/development/ocaml-modules/lens/default.nix
index d68b31e41cc4..27a753ae81a5 100644
--- a/pkgs/development/ocaml-modules/lens/default.nix
+++ b/pkgs/development/ocaml-modules/lens/default.nix
@@ -1,12 +1,12 @@
-{ lib, fetchurl, ppx_deriving, ppxfind, buildDunePackage }:
+{ lib, fetchzip, ppx_deriving, ppxfind, buildDunePackage }:
 
 buildDunePackage rec {
   pname = "lens";
   version = "1.2.3";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://github.com/pdonadeo/ocaml-lens/archive/v${version}.tar.gz";
-    sha256 = "0mg4lfjp3c5fy68j822kbw4i1jz82msfwxxbb7jklga7jvfpcs95";
+    sha256 = "09k2vhzysx91syjhgv6w1shc9mgzi0l4bhwpx1g5pi4r4ghjp07y";
   };
 
   minimumOCamlVersion = "4.04.1";
