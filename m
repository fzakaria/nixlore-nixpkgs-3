From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Fri, 16 Mar 2018 22:01:56 +0000
Message-ID: <37199.patch.5502bcd3f7fc@nixpkgs.nixlore.dev>
In-Reply-To: <37199@nixpkgs.nixlore.dev>
References: <37199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37199/commits/5502bcd3f7fce68d95e530320b3e3514e0ed3454
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubernetes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index a906da0ba21c..72072d6f465a 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
       # Fixes critical kube-proxy failure on iptables-restore >= 1.6.2 and
       # non-critical failures on prior versions.
       url = "https://github.com/kubernetes/kubernetes/commit/34ce573e9992ecdbc06dff1b4e3d0e9baa8353dd.patch";
-      sha256 = "189jajilys5zd0x4asbp6by8y3jl5hfaifqqjiq1h2bv00v1qdym";
+      sha256 = "1sd9qgc28zr6fkk0441f89bw8kq2kadys0qs7bgivy9cmcpw5x5p";
     })
   ];
 
