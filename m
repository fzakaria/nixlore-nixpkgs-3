From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipfs-cluster: use Go 1.26
Date: Wed, 30 Dec 2026 16:08:50 +0000
Message-ID: <609487.patch.ce7cb73cbbbf@nixpkgs.nixlore.dev>
In-Reply-To: <609487@nixpkgs.nixlore.dev>
References: <609487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609487/commits/ce7cb73cbbbff10db510ba66b420640738e50d16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e41709318577a8fc1bfb5928d00e93dd9dca16b3)
---
 pkgs/by-name/ip/ipfs-cluster/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/ipfs-cluster/package.nix b/pkgs/by-name/ip/ipfs-cluster/package.nix
index 401e224b57a6..afefd36d3e15 100644
--- a/pkgs/by-name/ip/ipfs-cluster/package.nix
+++ b/pkgs/by-name/ip/ipfs-cluster/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
-  buildGoModule,
+  # Vendored cockroachdb/swiss does not compile with Go 1.27:
+  # https://github.com/ipfs-cluster/ipfs-cluster/issues/2330
+  buildGo126Module,
   fetchFromGitHub,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "ipfs-cluster";
   version = "1.1.6";
 
@@ -25,6 +27,8 @@ buildGoModule (finalAttrs: {
         #     peer_manager_test.go:247: failed to dial: failed to dial QmSookyjcPhxchnHeo2jtssHqe8zdmhgEQiY61yUcWjWp5: all dials failed
         #           * [/ip4/127.0.0.1/tcp/46571] dial backoff
         "TestClustersPeerAddInUnhealthyCluster"
+        # Can hang until the test timeout when a peer disconnects during an upload
+        "TestAddOnePeerFails"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
