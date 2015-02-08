From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] Use buildFlags in buildGoPackage instead of makeFlags
Date: Sun, 08 Feb 2015 19:21:33 +0000
Message-ID: <6237.patch.4ce497e74f3a@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/4ce497e74f3aaf2fb1c0c9521505568c61a7ccbb
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/pond/default.nix | 2 +-
 pkgs/tools/misc/ngrok/default.nix             | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/pond/default.nix b/pkgs/applications/networking/pond/default.nix
index cec1619f32ef..8e89d75dd546 100644
--- a/pkgs/applications/networking/pond/default.nix
+++ b/pkgs/applications/networking/pond/default.nix
@@ -16,7 +16,7 @@ buildGoPackage rec {
 
   buildInputs = [ trousers net crypto protobuf ed25519 ];
     
-  makeFlags = "--tags nogui";
+  buildFlags = "--tags nogui";
 
   meta = with lib; {
     description = "Forward secure, asynchronous messaging for the discerning";
diff --git a/pkgs/tools/misc/ngrok/default.nix b/pkgs/tools/misc/ngrok/default.nix
index e91278c5037c..fa890cfe0fc1 100644
--- a/pkgs/tools/misc/ngrok/default.nix
+++ b/pkgs/tools/misc/ngrok/default.nix
@@ -27,7 +27,7 @@ buildGoPackage rec {
   buildInputs = [ git log4go websocket go-vhost mousetrap termbox-go rcrowley.go-metrics
                   yaml-v1 go-bindata go-update binarydist osext ];
 
-  makeFlags = "-tags release";
+  buildFlags = "-tags release";
 
   meta = with stdenv.lib; {
     description = "Reverse proxy that creates a secure tunnel between from a public endpoint t
