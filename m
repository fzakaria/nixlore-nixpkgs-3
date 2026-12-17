From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch: 3.7.1 -> 3.7.2
Date: Thu, 17 Dec 2026 02:07:56 +0000
Message-ID: <603482.patch.cbb54c26f6cb@nixpkgs.nixlore.dev>
In-Reply-To: <603482@nixpkgs.nixlore.dev>
References: <603482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603482/commits/cbb54c26f6cbfed870855b478ecfa1ceec18b8db
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvswitch/ovs/blob/branch-3.7/NEWS

Not-cherry-picked-because: 26.11 and master are on 4.x branch.
---
 pkgs/by-name/op/openvswitch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 60affdc9cfa6..129935d69d46 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if withDPDK then "openvswitch-dpdk" else "openvswitch";
-  version = "3.7.1";
+  version = "3.7.2";
 
   src = fetchFromGitHub {
     owner = "openvswitch";
     repo = "ovs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3FQjV4BZZpn7Loiu9Xm30cCqzkU1HgJ3sAc+I6D8OvQ=";
+    hash = "sha256-E5NiMmAWmevZEsPwgMlw3jo7QdbtfWpn0cTm22irzjM=";
   };
 
   outputs = [
