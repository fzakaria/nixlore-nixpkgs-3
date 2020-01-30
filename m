From: "Sergey Lukjanov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubernetes-helm: drop unneeded goPackagePath from legacy go support
Date: Thu, 30 Jan 2020 00:41:01 +0000
Message-ID: <78796.patch.6f2523e1b3d9@nixpkgs.nixlore.dev>
In-Reply-To: <78796@nixpkgs.nixlore.dev>
References: <78796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78796/commits/6f2523e1b3d9f9eb4d3f3d59f9e8d962efc1a6e9
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Wael Nasreddine <wael.nasreddine@gmail.com>
---
 pkgs/applications/networking/cluster/helm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
index 318253f2c43d..6ceee567592e 100644
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ b/pkgs/applications/networking/cluster/helm/default.nix
@@ -12,7 +12,6 @@ buildGoModule rec {
   };
   modSha256 = "1kmm6yb03g9lsz380rvf32j4icp3rcq7ixxcgsxfgpwqvq08zkn6";
 
-  goPackagePath = "k8s.io/helm";
   subPackages = [ "cmd/helm" ];
   buildFlagsArray = [ "-ldflags=-w -s -X helm.sh/helm/v3/internal/version.version=v${version}" ];
 
