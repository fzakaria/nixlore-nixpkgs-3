From: "Sebastian Hagen" <sh_c_git@memespace.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifont: Switch sources to GNU mirrors.
Date: Thu, 15 Dec 2016 09:10:04 +0000
Message-ID: <21170.patch.4522c4f5dee8@nixpkgs.nixlore.dev>
In-Reply-To: <21170@nixpkgs.nixlore.dev>
References: <21170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21170/commits/4522c4f5dee8f9829e7ab9372793f6bd72ce17eb
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current (fossies) mirror doesn't host these tarballs anymore.
---
 pkgs/data/fonts/unifont/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/unifont/default.nix b/pkgs/data/fonts/unifont/default.nix
index 76537c89571f..e62268abd49d 100644
--- a/pkgs/data/fonts/unifont/default.nix
+++ b/pkgs/data/fonts/unifont/default.nix
@@ -5,12 +5,12 @@ stdenv.mkDerivation rec {
   version = "9.0.01";
 
   ttf = fetchurl {
-    url = "http://fossies.org/linux/unifont/font/precompiled/${name}.ttf";
+    url = "mirror://gnu/unifont/${name}/${name}.ttf";
     sha256 = "0n2vdzrp86bjxfyqgmryrqckmjiiz4jvsfz9amgg3dv2p42y0dhd";
   };
 
   pcf = fetchurl {
-    url = "http://fossies.org/linux/unifont/font/precompiled/${name}.pcf.gz";
+    url = "mirror://gnu/unifont/${name}/${name}.pcf.gz";
     sha256 = "1n3zff46pk6s2x5y7h76aq7h9wfq2acv77gpmxkhz5iwvbpxgb4z";
   };
 
