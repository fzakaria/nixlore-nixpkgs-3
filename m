From: "Alexander Kahl" <ak@sodosopa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use `version` instead of `src.rev` in name
Date: Fri, 02 Dec 2016 21:26:46 +0000
Message-ID: <20868.patch.98f910d7cb87@nixpkgs.nixlore.dev>
In-Reply-To: <20868@nixpkgs.nixlore.dev>
References: <20868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20868/commits/98f910d7cb87bcdfbcfee435b8d2b953ec316081
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sisco.lv2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/sisco.lv2/default.nix b/pkgs/applications/audio/sisco.lv2/default.nix
index e5e5ac1afd25..d429d5452345 100644
--- a/pkgs/applications/audio/sisco.lv2/default.nix
+++ b/pkgs/applications/audio/sisco.lv2/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, lv2, pkgconfig, mesa, cairo, pango, libjack2 }:
 
 let
-  name = "sisco.lv2-${src.rev}";
+  name = "sisco.lv2-${version}";
   version = "0.7.0";
 
   robtkVersion = "80a2585253a861c81f0bfb7e4579c75f5c73af89";
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   inherit name;
 
   srcs = [ src robtkSrc ];
-  sourceRoot = "${name}-src";
+  sourceRoot = "sisco.lv2-${src.rev}-src";
 
   buildInputs = [ pkgconfig lv2 pango cairo libjack2 mesa ];
 
