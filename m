From: "Erin Shepherd" <erin.shepherd@e43.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Consul to 1.2.2
Date: Sun, 29 Jul 2018 13:51:28 +0000
Message-ID: <44192.patch.9cd7b70a4a0e@nixpkgs.nixlore.dev>
In-Reply-To: <44192@nixpkgs.nixlore.dev>
References: <44192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44192/commits/9cd7b70a4a0ef0b90c95f060ba2d74e27b3bc203
X-GitHub-Login: erincandescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/consul/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
index 5cf192791000..b1cdacd67045 100644
--- a/pkgs/servers/consul/default.nix
+++ b/pkgs/servers/consul/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, buildGoPackage, consul-ui, fetchFromGitHub }:
+{ stdenv,  buildGoPackage, consul-ui, fetchFromGitHub }:
 
 buildGoPackage rec {
   name = "consul-${version}";
-  version = "0.9.3";
+  version = "1.2.2";
   rev = "v${version}";
 
   goPackagePath = "github.com/hashicorp/consul";
@@ -11,7 +11,7 @@ buildGoPackage rec {
     owner = "hashicorp";
     repo = "consul";
     inherit rev;
-    sha256 = "1176frp7kimpycsmz9wrbizf46jgxr8jq7hz5w4q1x90lswvrxv3";
+    sha256 = "1dfmzbqnfazqfp6xr6xvrr3ziy0c46sk90cnfcfs8wwj13lfks3j";
   };
 
   # Keep consul.ui for backward compatability
