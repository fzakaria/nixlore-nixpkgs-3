From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heapster: fix build
Date: Sat, 17 Mar 2018 19:03:16 +0000
Message-ID: <37270.patch.690939730ad2@nixpkgs.nixlore.dev>
In-Reply-To: <37270@nixpkgs.nixlore.dev>
References: <37270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37270/commits/690939730ad227a19072e3390c6b0bc5ea3e2f22
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchFromGitHub returned a different sha256 for the same revision
---
 pkgs/servers/monitoring/heapster/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/heapster/default.nix b/pkgs/servers/monitoring/heapster/default.nix
index db3c518c7296..39c048576388 100644
--- a/pkgs/servers/monitoring/heapster/default.nix
+++ b/pkgs/servers/monitoring/heapster/default.nix
@@ -10,7 +10,7 @@ buildGoPackage rec {
     inherit rev;
     owner = "kubernetes";
     repo = "heapster";
-    sha256 = "057z9imgd2gvcbvahja3i26jzgm33dmfaxraakmcr4a2xfhj50hq";
+    sha256 = "1vg83207y7yigydnnhlvzs3s94vx02i56lqgs6a96c6i3mr3ydpb";
   };
 
   preBuild = ''
