From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spin: 6.4.7 -> 6.4.8
Date: Fri, 09 Mar 2018 21:33:56 +0000
Message-ID: <36696.patch.02de767bf7df@nixpkgs.nixlore.dev>
In-Reply-To: <36696@nixpkgs.nixlore.dev>
References: <36696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36696/commits/02de767bf7df53fe9d68403f28989ac5bee9fba6
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/12jh28iy7m99x5gysgy5m6qzz3yps25z-spin-6.4.8/bin/spin -V` and found version 6.4.8
- ran `/nix/store/12jh28iy7m99x5gysgy5m6qzz3yps25z-spin-6.4.8/bin/.spin-wrapped -V` and found version 6.4.8
- found 6.4.8 with grep in /nix/store/12jh28iy7m99x5gysgy5m6qzz3yps25z-spin-6.4.8
- found 6.4.8 in filename of file in /nix/store/12jh28iy7m99x5gysgy5m6qzz3yps25z-spin-6.4.8
---
 pkgs/development/tools/analysis/spin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/spin/default.nix b/pkgs/development/tools/analysis/spin/default.nix
index 284bf26782fe..0b69e27649d7 100644
--- a/pkgs/development/tools/analysis/spin/default.nix
+++ b/pkgs/development/tools/analysis/spin/default.nix
@@ -7,12 +7,12 @@ let
 
 in stdenv.mkDerivation rec {
   name = "spin-${version}";
-  version = "6.4.7";
+  version = "6.4.8";
   url-version = stdenv.lib.replaceChars ["."] [""] version;
 
   src = fetchurl {
     url = "http://spinroot.com/spin/Src/spin${url-version}.tar.gz";
-    sha256 = "17m2xaag0jns8hsa4466zxq35ylg9fnzynzvjjmx4ympbiil6mqv";
+    sha256 = "1rvamdsf0igzpndlr4ck7004jw9x1bg4xyf78zh5k9sp848vnd80";
   };
 
   nativeBuildInputs = [ makeWrapper ];
