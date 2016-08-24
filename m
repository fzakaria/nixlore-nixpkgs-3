From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] etcd: add meta information
Date: Wed, 24 Aug 2016 18:14:37 +0000
Message-ID: <17969.patch.235440ec3441@nixpkgs.nixlore.dev>
In-Reply-To: <17969@nixpkgs.nixlore.dev>
References: <17969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17969/commits/235440ec34411a62ccb455fc9537f92999dff618
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/etcd/default.nix b/pkgs/servers/etcd/default.nix
index 57eb877cd79c..988f6f6c82c2 100644
--- a/pkgs/servers/etcd/default.nix
+++ b/pkgs/servers/etcd/default.nix
@@ -1,5 +1,7 @@
 { stdenv, lib, libpcap, buildGoPackage, fetchFromGitHub }:
 
+with lib;
+
 buildGoPackage rec {
   name = "etcd-${version}";
   version = "3.0.6";
@@ -17,4 +19,12 @@ buildGoPackage rec {
   goDeps = ./deps.json;
 
   buildInputs = [ libpcap ];
+
+  meta = {
+    description = "Distributed reliable key-value store for the most critical data of a distributed system";
+    license = licenses.asl20;
+    homepage = https://coreos.com/etcd/;
+    maintainers = with maintainers; [offline];
+    platforms = with platforms; linux;
+  };
 }
