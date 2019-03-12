From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tamsyn: refactor
Date: Tue, 12 Mar 2019 03:36:11 +0000
Message-ID: <57482.patch.6de2a1de3782@nixpkgs.nixlore.dev>
In-Reply-To: <57482@nixpkgs.nixlore.dev>
References: <57482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57482/commits/6de2a1de3782197c37cc51ec31be3200727a73a6
X-GitHub-Login: robertseaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: robertseaton <robbpseaton@gmail.com>
---
 pkgs/data/fonts/tamsyn/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/tamsyn/default.nix b/pkgs/data/fonts/tamsyn/default.nix
index c538151fb4ac..49279e7d4b56 100644
--- a/pkgs/data/fonts/tamsyn/default.nix
+++ b/pkgs/data/fonts/tamsyn/default.nix
@@ -3,7 +3,8 @@
 let
   version = "1.11"; 
 in stdenv.mkDerivation {
-  name = "tamsyn-font-${version}";
+  pname = "tamsyn-font";
+  inherit version;
 
   src = fetchurl {
     url = "http://www.fial.com/~scott/tamsyn-font/download/tamsyn-font-${version}.tar.gz";
