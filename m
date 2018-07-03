From: "Gavin Rogers" <gavin.rogers@holo.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Fix: switch expression to use fetchFromGitHub
Date: Tue, 03 Jul 2018 20:00:34 +0000
Message-ID: <42937.patch.0090b88ec30b@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937/commits/0090b88ec30bda8ebe68e8e88f9ca6cd27400e4b
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/holochain-go/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/holochain-go/default.nix b/pkgs/servers/holochain-go/default.nix
index 867ef1f1c2dc..8cc9e1aee66e 100644
--- a/pkgs/servers/holochain-go/default.nix
+++ b/pkgs/servers/holochain-go/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchgit }:
+{ stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
   name = "holochain-go${version}";
@@ -8,7 +8,7 @@ buildGoPackage rec {
   goPackagePath = "github.com/holochain/holochain-proto";
 
 
-  src = fetchFromGithub {
+  src = fetchFromGitHub {
     inherit rev;
     owner = "holochain";
     repo = "holochain-proto";
