From: "Sam Doshi" <sam@metal-fish.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencc: fix broken build
Date: Sat, 01 Feb 2020 12:11:35 +0000
Message-ID: <79009.patch.c5ccad8ec155@nixpkgs.nixlore.dev>
In-Reply-To: <79009@nixpkgs.nixlore.dev>
References: <79009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79009/commits/c5ccad8ec155d1668543632210ae7685132c1983
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LD_LIBRARY_PATH update from 3cd8ce3 causes opencc to stop building.

See also: #76804
---
 pkgs/tools/text/opencc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/opencc/default.nix b/pkgs/tools/text/opencc/default.nix
index 01b16908fb7c..3866623b0670 100644
--- a/pkgs/tools/text/opencc/default.nix
+++ b/pkgs/tools/text/opencc/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
 
   makeFlags = [
     # let intermediate tools find intermediate library
-    "LD_LIBRARY_PATH=$LD_LIBRARY_PATH\${LD_LIBRARY_PATH:+:}$(CURDIR)/src"
+    "LD_LIBRARY_PATH=$(CURDIR)/src"
   ];
 
   # Parallel building occasionaly fails with: Error copying file "/tmp/nix-build-opencc-1.0.5.drv-0/OpenCC-ver.1.0.5/build/src/libopencc.so.1.0.0" to "/tmp/nix-build-opencc-1.0.5.drv-0/OpenCC-ver.1.0.5/build/src/tools".
