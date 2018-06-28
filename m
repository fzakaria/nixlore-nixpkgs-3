From: "Gavin Rogers" <gavin.rogers@holo.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] Cleanup: remove v from version and use fetchFromGithub
Date: Thu, 28 Jun 2018 12:11:09 +0000
Message-ID: <42725.patch.c2f41fd15135@nixpkgs.nixlore.dev>
In-Reply-To: <42725@nixpkgs.nixlore.dev>
References: <42725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42725/commits/c2f41fd1513513abb00d683a10c155b5a5298d1a
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More housecleaning, also as per @Mic92. He's right, as it says in the manual, to
use fetchFromGithub instead of fetchgit

> Best: Fetches a snapshot archive and you get the rev you want.
---
 pkgs/servers/holochain-go/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/holochain-go/default.nix b/pkgs/servers/holochain-go/default.nix
index 0a3b8a8c9531..b76c73e06f24 100644
--- a/pkgs/servers/holochain-go/default.nix
+++ b/pkgs/servers/holochain-go/default.nix
@@ -2,15 +2,16 @@
 
 buildGoPackage rec {
   name = "holochain-go${version}";
-  version = "v0.1.0-alpha";
+  version = "0.1.0-alpha";
   rev = "a17510b910a7a377441c152b8dccdbae1999f63f";
 
   goPackagePath = "github.com/holochain/holochain-proto";
 
 
-  src = fetchgit {
+  src = fetchFromGithub {
     inherit rev;
-    url = "https://github.com/holochain/holochain-proto";
+    owner = "holochain";
+    repo = "holochain-proto";
     sha256 = "19l29jnr63ximmyn4i4llv2mdwh306c2mpzmx2anj9z12wjpach0";
   };
 
