From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] ngrok: fix build
Date: Thu, 28 May 2015 18:01:22 +0000
Message-ID: <8043.patch.76d7b9f24b88@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/76d7b9f24b888fc711b82de7b08c9f3947159bb1
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24ae56e7fe097200143e29083969b009ed223071)
---
 pkgs/tools/misc/ngrok/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ngrok/default.nix b/pkgs/tools/misc/ngrok/default.nix
index c3019d722afd..5b55175217a0 100644
--- a/pkgs/tools/misc/ngrok/default.nix
+++ b/pkgs/tools/misc/ngrok/default.nix
@@ -25,7 +25,7 @@ buildGoPackage rec {
   '';
 
   buildInputs = [ git log4go websocket go-vhost mousetrap termbox-go rcrowley.go-metrics
-                  yaml-v1 go-bindata go-update binarydist osext ];
+                  yaml-v1 go-bindata.bin go-update binarydist osext ];
 
   buildFlags = "-tags release";
 
