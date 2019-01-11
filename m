From: "Alex Ameen" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] genymotion: refactor src url
Date: Fri, 11 Jan 2019 07:28:20 +0000
Message-ID: <53795.patch.b7c63564ad2b@nixpkgs.nixlore.dev>
In-Reply-To: <53795@nixpkgs.nixlore.dev>
References: <53795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53795/commits/b7c63564ad2b667144ecd10714328c02131f5d34
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last commit mistakenly reverted the URL to "old" again. The change has been re-applied.
---
 pkgs/development/mobile/genymotion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
index 7ba09479c3c0..8b66d0ca540e 100644
--- a/pkgs/development/mobile/genymotion/default.nix
+++ b/pkgs/development/mobile/genymotion/default.nix
@@ -10,11 +10,11 @@ let
   libPath = "${stdenv.lib.makeLibraryPath packages}";
 in
 stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
   pname = "genymotion";
   version = "2.8.0";
+  name = "${pname}-${version}";
   src = requireFile {
-    url = https://www.genymotion.com/download/;
+    url = "https://dl.genymotion.com/release/genymotion-${version}/genymotion-${version}-linux_x64.bin";
     name = "genymotion-${version}-linux_x64.bin";
     sha256 = "0lvfdlpmmsyq2i9gs4mf6a8fxkfimdr4rhyihqnfhjij3fzxz4lk";
   };
