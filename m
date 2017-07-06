From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] consul-exporter: simplify slightly
Date: Thu, 06 Jul 2017 04:51:08 +0000
Message-ID: <27162.patch.97c3f86d8fcb@nixpkgs.nixlore.dev>
In-Reply-To: <27162@nixpkgs.nixlore.dev>
References: <27162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27162/commits/97c3f86d8fcb15a3b2844c9bbc945883437e0b15
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/consul-exporter.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/consul-exporter.nix b/pkgs/servers/monitoring/prometheus/consul-exporter.nix
index db3e774f68b2..47abcb33ee79 100644
--- a/pkgs/servers/monitoring/prometheus/consul-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/consul-exporter.nix
@@ -3,14 +3,13 @@
 buildGoPackage rec {
   name = "consul_exporter-${version}";
   version = "0.3.0";
-  rev = "v${version}";
 
   goPackagePath = "github.com/prometheus/consul_exporter";
 
   src = fetchFromGitHub {
-    inherit rev;
     owner = "prometheus";
     repo = "consul_exporter";
+    rev = "v${version}";
     sha256 = "1zffbxyfmqpbdqkx5rb5vjgd9j4p4zcrh6jvn1zhbdzrcs7khnd9";
   };
 
