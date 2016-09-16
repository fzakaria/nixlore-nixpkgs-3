From: =?utf-8?q?Micha=C3=ABl_Faille?= <michael@faille.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Kubernetes : 1.2.4 -> 1.3.6
Date: Fri, 16 Sep 2016 19:30:39 +0000
Message-ID: <18673.patch.8ea646a20d92@nixpkgs.nixlore.dev>
In-Reply-To: <18673@nixpkgs.nixlore.dev>
References: <18673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18673/commits/8ea646a20d92688e7c55c788f717150a205048fd
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubernetes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index 3a63ce7d21f9..94fc96e99574 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "kubernetes-${version}";
-  version = "1.2.4";
+  version = "1.3.6";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kubernetes";
     rev = "v${version}";
-    sha256 = "1a3y0f1l008ywkwwygg9vn2rb722c54i3pbgqks38gw1yyvgbiih";
+    sha256 = "0w0f9chmrvkqrrsd5cdf3cwgcybw4472rfmwv0xq2v74lgd89mmm";
   };
 
   buildInputs = [ makeWrapper which go iptables rsync ];
